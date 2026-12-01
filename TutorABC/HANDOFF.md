# 交接文档：TutorABC 备课插件

> 写给接手的人（或 Creator mode 会话）。读完这份就能继续干活，不需要重述历史。
> 最后更新：2026-11-16

---

## 1. 这是什么

一个 DSH 插件 `dsh-tutorabc-lesson`，把在线英语老师（TutorABC 平台）的备课流程自动化：

- 查近期课表
- 抓课件（幻灯片 + 教师备注 + 学生档案）
- 读写课后 progress report
- 提供一个网页表单，用于填写和提交报告

**用户身份**：TutorABC 在线英语教师，账号 `asterix314@163.com`，conSn `133417`。
**学生**：明甜 / Ming Tian，Level 4 (CEFR A2)，clientSn `700004170`。

---

## 2. 当前状态（截至交接时）

### 已完成并验证

| 能力 | 状态 | 验证方式 |
|---|---|---|
| `tutorabc_login` | ✅ | 真实登录成功，写入 profile |
| `tutorabc_upcoming` | ✅ | 真实课表，能拿到 sessionSn/materialId |
| `tutorabc_material` | ✅ | 抓 11 张幻灯片，与手工抓的**逐字节 SHA256 相同** |
| `tutorabc_report`（读） | ✅ | 读回用户手动提交的 887 字符正文 + 全部评分 |
| `tutorabc_report`（写） | ⚠️ **未端到端验证** | 用「拦截 fetch」验证了字段组装正确，但没真提交过 |
| Web 页面（载入/回填） | ✅ | 浏览器实测：表单显示、评分回填、正文读取都正常 |
| Web 页面（AI 起草） | ⚠️ **未验证** | 按钮存在，未在真实环境跑过 |
| Web 页面（提交） | ⚠️ **未验证** | 同上 |

### 已知缺陷（下一步要修）

**① 课表为空时无法选课（阻塞使用）**

页面下拉框只列「近期已排定的课」。用户当前未来 21 天没有学生约课，所以下拉框是空的，**进不了表单**。但历史课（如 11/15 那节）其实有报告可填。

修法建议：加「手动输入 sessionSn」输入框，或让 `getSessionSchedule` 往前查几天。

**② 登录态约 1 小时过期**

今天实测两次过期（`10502 鉴权失败:登录超时`）。过期后课表 API 全部失效。
注意：**报告页走的是另一套 ASP 会话，可能仍然可用**，两者鉴权独立。

**③ 未验证的两条路径**

「AI 起草」按钮和「提交」按钮都没在真实环境跑过。

---

## 3. 代码结构

```
~/work/TutorABC/dsh-tutorabc-lesson/
├── package.json              # dsh.bundle.patch + dsh.client
├── cordis.patch.yml          # 插入插件行
├── lib/
│   ├── index.js              # 插件入口：注册 4 个工具 + webServer
│   ├── client.js             # 浏览器半边：侧栏入口 + iframe
│   │
│   ├── moli.js               # moli 调用层（PATH 查找、profile 目录、childEnv）
│   ├── pagescript.js         # 页面内脚本：按天查课表
│   ├── pagestate.js          # 页面返回值归一化
│   ├── upcoming.js           # 课表解析（flattenDays / isRealSession）
│   ├── tools.js              # tutorabc_upcoming
│   ├── login.js              # tutorabc_login
│   ├── loginscript.js        # 登录页填表脚本
│   │
│   ├── materialtool.js       # tutorabc_material
│   ├── materialscript.js     # 素材+档案抓取脚本
│   ├── material.js           # 素材解析（HTML→文本、跨页备注）
│   │
│   ├── reporttool.js         # tutorabc_report
│   ├── reportscript.js       # 报告页读/提交脚本
│   ├── report.js             # 报告纯逻辑（评分映射、校验、渲染）
│   │
│   ├── webserver.js          # 静态文件 + 路由工具
│   └── webapi.js             # 4 个 JSON 接口的实现
└── web/
    ├── index.html            # 仿 TutorABC 的表单页面
    ├── style.css
    └── app.js                # 页面逻辑（无框架）
```

**设计原则**：纯逻辑（解析、校验、渲染）与 I/O（moli 调用、HTTP）分离，前者可单测。

---

## 4. 工具签名

```
tutorabc_upcoming({ days? })                    # 1-30，默认 7
tutorabc_login({ force? })                      # 凭据从环境变量读
tutorabc_material({ sessionSn, materialId?, ... })   # 下载幻灯片+备注+档案
tutorabc_report({ sessionSn, clientProgress?, teachersNote?, ratings?,
                  material?, presenceStatus?, hasTechnicalProblem?,
                  suggestionTag?, submit? })     # 默认 dry-run
```

`tutorabc_report` 的 `submit` 默认 `false`，必须显式传 `true` 才真提交。这是刻意设计——报告客户可见且站点不允许重复提交。

---

## 5. 关键接口（都是实测出来的）

### 认证
```
POST https://consultant-api.tutorabcglobal.com.hk/consultant/api/login
body: { email, password, ... }
返回 data.sessionToken
```

### 课表（**不是** `/api/session/v1/upcoming`）
```
POST {API_ROOT}/css/consultantSession/getSessionSchedule
body: { queryDate: "YYYY/MM/DD 00:00:00", token: "zvz8hEHrZw4%3d" }
header: x-con-session-token
```
- `API_ROOT = https://consultant-api.tutorabcglobal.com.hk`（**不带** `/consultant`）
- 按天查询，一天一条
- **限频**：连续请求第 5 次左右返回 `code 1030`，需 ≥1250ms 间隔

### 素材
```
POST {API_ROOT}/css/materialPreview/getPreview
body 必须带全 10 个字段：
  sessionSn, sst, materialId, compStatus, duration,
  sessionLocation, classType, sessionKindSn, lobbySn, sn
```
**少一个字段会 200 但 data 为空，不报错。**

### 学生档案
```
POST {API_ROOT}/css/consultantSession/getClientInfo
body: { sessionSn, clientSn, classType, sessionKindSn, level, token }
```
返回 `consultantComments`（历史评语）、`taSuggestions`（TA 内部备注）。

### 报告表单（老 ASP）
```
GET/POST https://consultant.tutorabcglobal.com.hk/ConsultantSystem/Report/ProgressReport?...
  sessionSn=...&isJr=false&conSn=<编码串>&sessionKind=...&isReEnter=false&subject=1001
```
- **`conSn` 里的 `=` 必须原样保留**，用 `URLSearchParams` 会编码成 `%3D`，服务端不认
- 评分字段真实命名是 `<Field>_<clientSn>`（如 `Participation_700004170`）
- `ProgressReportClientInfoList[0].<Field>` 只是隐藏副本，写它**不生效**
- 站点 HTML 用畸形属性 `=check`（不是 `checked`）
- 提交按钮 id 是拼错的 `sumbit`

---

## 6. 踩过的坑（别再踩）

### DSH schema 限制（**最容易犯**）
支持的 keyword 只有：
```
type / oneOf / properties / required / additionalProperties / items / enum / const + annotations
```
**不支持 `anyOf`，不支持 `type` 数组。** 写错会让整个插件 `fiberPhase: failed`，症状是页面一片白，但侧栏入口照常出现（client 半边独立加载）。

排查顺序：**先查 `plugin_manager` 的 `fiberPhase` 和 `diagnostic`**，不要猜前端。

### 其他
- **Host 进程的 `cwd` 是 `$HOME`**，不是会话工作区。写文件的工具必须让用户显式传绝对路径。
- **moli 的 `localStorage` 能跨进程持久化**（早先的失败是 `/tmp` 被沙箱隔离导致误判）。
- **子进程会继承 `process.env`**，传给 moli 前必须剔除凭据（已实现 `childEnv()`）。
- **模板字符串里引用 Node 侧变量必须 `JSON.stringify`**，否则浏览器端 `ReferenceError`。
- **幻灯片 URL 后缀是 `.png` 但字节是 JPEG**，必须存 `.jpg`。
- **课表里 `[Booked]` 是教师开放的空白时段，不是课**。真课有 `sessionSn`、`classType=1`、`materialSn>0`。

---

## 7. 运行环境

```
插件位置   ~/work/TutorABC/dsh-tutorabc-lesson/
           （软链到 ~/.dsh/profiles/web/node_modules/）
profile    web
moli       ~/work/TutorABC/bin/moli（v1.1.24，不在 PATH，需 TUTORABC_MOLI 或放 PATH）
登录态     ~/.dsh/tutorabc-profile（moli profile 目录）
凭据       TUTORABC_EMAIL / TUTORABC_PASSWORD 环境变量
```

**改完代码必须重启 dsh**——Host 会缓存模块。

---

## 8. 下一步建议（按优先级）

1. **修「课表为空时无法选课」** —— 当前阻塞使用，最该先做。
2. **验证「AI 起草」按钮** —— 已写好但没跑过，可能有问题。
3. **验证提交路径** —— 用一节课真跑一次（目前只有 11/15 那节已提交，无法重试）。
4. **处理登录态过期** —— 加自动续期，或至少在页面显示剩余时间。
5. **考虑接录像** —— 用户原本的规划，需要 Windows 侧 OBS 双轨录制 + ASR，是独立的大块工作。

---

## 9. 相关文件

| 路径 | 内容 |
|---|---|
| `~/work/TutorABC/lessons/2026111519285974/` | 11/15 那节课的素材（11 张幻灯片 + notes.md） |
| `~/work/TutorABC/draft/client-progress-v3.txt` | 用户定稿的报告文案（887 字符） |
| `~/work/TutorABC/tutorabc-schedule-findings.md` | 另一个会话的课表接口调研简报 |
| `~/work/TutorABC/wildfire-materials.md` | 11/15 课件全文提纯 |
| `~/work/TutorABC/wildfire-script/index.html` | 那节课的教师讲稿（网页版） |

---

## 10. 给 Creator mode 的建议

这个插件的**代码结构已经成型**，剩下的是修 bug 和补验证，不是从零设计。

Creator mode 的优势是 `cordis_inspect_list` / `cordis_inspect_query` 能查运行时 API 签名。**建议在改 schema 或注册新插件前，先用它查一下实际约束**——这次连续两次 schema 写错（`type` 数组、`anyOf`）就是因为没查证。

启动时可以直接说：

> 读 `~/work/TutorABC/dsh-tutorabc-lesson/` 和同目录的 `HANDOFF.md`。
> 先修「课表为空时无法选课」，然后验证 AI 起草按钮。
