# dsh-tutorabc-lesson

TutorABC 备课插件。给 agent 两个工具：

- `tutorabc_upcoming` —— 读近期课表，拿到 `sessionSn` 和 `materialId`
- `tutorabc_login` —— 用环境变量里的凭据登录一次，把登录态存进 moli profile

## 它做什么

### `tutorabc_upcoming({ days?: 1–30 })`

→ `{ ok, sessions: [{ sessionSn, startTime, studentName, materialTitle, materialId }], note? }`

```
未来 7 天 + 过去 14 天共 2 节课：
1. 2026-11-16 20:00 · Amy Chen · Free Talk · sessionSn=SN-0001 · materialId=MAT-8891
2. 2026-11-17 19:00 · Ben / Coco · Junior Storytelling · sessionSn=SN-0002 · materialId=MAT-9002
```

- 默认查询窗口：未来 `days` 7 天（一周）+ 过去 `lookback` 14 天（两周）。超出 1–30 / 0–14 会被夹到边界。
- 今天之前 2 小时算作「还在上」，更早的课不返回。
- 所有失败都走 `note` 返回，工具不会抛异常。

### `tutorabc_login({ force?: boolean })`

→ `{ ok, method: 'reused' | 'fresh', note? }`

- `method: 'reused'` —— 现有登录态还有效，什么都没做。
- `method: 'fresh'` —— 这次真的登录了（或尝试登录但失败）。
- `force: true` 时不检查现有登录态，强制重新登录。
- 凭据只从环境变量读，**不是**工具参数，不会出现在对话里。

## 认证

登录态存在一个 [moli](https://github.com/lexmount/moli) profile 目录里，首选 `$DSH_HOME/tutorabc-profile`（即 `~/.dsh/tutorabc-profile`）。

profile 目录按固定候选探测（首选目录 → `$DSH_HOME/tutorabc-profile` → 临时目录），取第一个可写的。提示里写的永远是**这次实际会用的那个目录**。

| 变量 | 作用 |
| --- | --- |
| `TUTORABC_EMAIL` | 登录邮箱，`tutorabc_login` 用 |
| `TUTORABC_PASSWORD` | 登录密码，`tutorabc_login` 用 |
| `TUTORABC_MOLI` | moli 可执行文件的绝对路径 |
| `TUTORABC_PROFILE_DIR` | 指定 profile 目录（可写时优先用它） |

moli 的查找顺序：`TUTORABC_MOLI` → `PATH` 上的 `moli` → `~/.local/bin/moli` → `~/work/TutorABC/bin/moli`。都找不到时返回一条说明，不会静默失败。

### 第一次使用

**推荐：直接调 `tutorabc_login`。**

前提是 Host 进程的环境里有 `TUTORABC_EMAIL` / `TUTORABC_PASSWORD`。设好后在会话里说「登录 TutorABC」或直接调用该工具即可。

它会做这几件事：

1. 先打一次课表接口，登录态还有效就直接复用（`method: 'reused'`），不重复登录；
2. 否则打开登录页，按 `type` / `placeholder` 找输入框（不按下标，容忍改版），用原生 setter + `input`/`change` 事件填表（Vue 的 `v-model` 只认这个，直接赋 `.value` 不生效），勾选条款复选框；
3. 调站点的 `/api/login` 拿 `sessionToken`（不点按钮 —— 点按钮会触发跳转，把求值上下文弄丢）；
4. 把 token **同时**写进 cookie 和 localStorage，再打一次课表接口验证真的能用；
5. 全程密码不出现在 note / 返回值 / 日志里。

两个环境变量缺失时，工具直接返回「未设置 TUTORABC_EMAIL / TUTORABC_PASSWORD 环境变量」，不会交互式索取，也不会回显任何值（连遮蔽都不做）。

**如果遇到验证码**（`errorCode 6`），自动登录到此为止，工具会要求你手动登录。手动路径：

- **A. 导入 cookie** —— 在你自己的浏览器登录后台，F12 → Application → Cookies 导出 `consultant.tutorabcglobal.com.hk` 的 cookie 成 Netscape 格式，然后：

  ```bash
  moli import --profile-dir <提示里给出的那个目录> --cookie-jar cookies.txt
  ```

- **B. 只写 token** —— 在已登录页面控制台执行 `copy(localStorage.getItem("sessionToken"))`，然后：

  ```bash
  printf '%s' 'localStorage.setItem("sessionToken","<你的 token>")' \
    | moli fetch -P <提示里给出的那个目录> --disable-js --eval-file - \
        -t 60000 -L error https://consultant.tutorabcglobal.com.hk/views/portal/mySession/index.html
  ```

> `moli serve` 是纯 headless 的 CDP 端点，没有可点的界面，**不能**靠它登录。

### 已知限制

- **设备风控**：站点有 `devicecheck` 接口，换设备登录可能被拦。登录后立刻 10502 时，`note` 会提示这可能是设备验证问题。
- **验证码**：出现 `showCodeImg` 就说明这次登录被要求人机验证，工具不会尝试破解。
- **登录页改版**：填表脚本按语义找字段，但若站点大改结构，会返回「登录页上找不到邮箱或密码输入框」。

## 读课表的路径

1. 打开课表页（页面自身 JS 关掉，避免站点在鉴权失败时改写 history 把求值上下文弄丢），取 `sessionToken`（先 `localStorage`，没有再读同名 cookie），在页面内 `POST /consultant/api/session/v1/upcoming`。
2. 接口不通或回包结构认不出来时，退回打开页面、从渲染后的课表 DOM 里抄。DOM 里没有 `sessionSn` / `materialId`，这时 `ok` 是 `false` 并在 `note` 里说明原因。
3. 接口回包缺学生名时，会再开一次页面按顺序从 DOM 补；数量对不上就不猜，只写进 `note`。

## 安全约定

- 密码不写进 profile、文件、命令行参数（argv 在 `ps` 里可见）。
- 凭据脚本经 stdin 喂给 `moli fetch --eval-file -`，moli 进程退出后内存即释放，不落盘。
- 失败信息只描述状态（如「密码错误」「需要验证码」），不回显凭据；另有 `redact()` 兜底，万一 moli 的 stderr 带出凭据也会被替换成 `***`。

## 明确不做

- 不读写、不提交任何进度报告。
- 除 moli 外没有外部依赖（只用 Node 内置模块）。

## 文件

- `lib/index.js` — 插件入口，注册两个工具
- `lib/tools.js` — `tutorabc_upcoming` 定义与流程编排
- `lib/login.js` — `tutorabc_login` 定义与流程编排
- `lib/moli.js` — 定位 moli、用 profile 跑 `moli fetch`
- `lib/pagescript.js` — 课表页脚本（取 token / 调接口 / 抄 DOM）
- `lib/loginscript.js` — 登录页脚本（填表 / 持久化 token）
- `lib/pagestate.js` — 页面脚本返回值归一化
- `lib/upcoming.js` — 回包解析、时间窗口、DOM 兜底解析
