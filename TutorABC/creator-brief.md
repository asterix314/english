# Creator mode 需求：tutorabc-lesson 插件（最小验证版）

> 用法：新建会话 → 模式选 **Creator mode** → 把下面「给 Creator 的原话」整段粘进去。

---

## 给 Creator 的原话（从这里开始复制）

请帮我创建一个 DSH 插件包（bundle），名字叫 `dsh-tutorabc-lesson`，只做**一个工具**，用于最小验证。

### 背景

我是一个在线英语老师，在 TutorABC 平台上课。我每周要准备课件、上课、课后写进度报告。我想把重复流程自动化。

插件会装进我的 `web` profile（`~/.dsh/profiles/web`）。请**参考已安装的 `dsh-guizang-design` 插件的结构**——它就在该 profile 的 `node_modules` 里，是同类东西的完整范例：`package.json` 的 `dsh.bundle.patch` 指向 `cordis.patch.yml`，`lib/index.js` 导出 `name` / `inject` / `apply`，`lib/tools.js` 定义工具。

### 这个版本只做一个工具

工具名：`tutorabc_upcoming`

作用：读取我 TutorABC 账号的**近期课表**，返回今天及最近几节课的列表（时间、学生名、sessionSn、materialId）。

**为什么有用**：我现在要手动从网页里找 URL、复制 sessionSn 才能让 agent 抓课件。有了这个工具，我只说「准备今晚的课」，agent 就能自己拿到 sessionSn。

### 实现要求

1. **认证方式：浏览器 profile 复用，不要存密码。**
   - 用 `moli` 这个 headless 浏览器 CLI（已在 PATH 外的 `~/work/TutorABC/bin/moli`，也可假设在 PATH 里；如果找不到就报错提示用户）。
   - 用 `moli fetch --profile-dir <目录>` 持久化登录态。profile 目录建议 `$DSH_HOME/tutorabc-profile`。
   - 首次使用或 session 过期时，moli 会跳到登录页。此时工具**不要尝试自动填密码**，而是返回一个明确提示：`登录态已过期，请运行 tutorabc_login 手动登录一次`（本次最小验证先不做登录工具，只把提示写清楚）。

2. **读课表的接口**：
   `POST https://consultant-api.tutorabcglobal.com.hk/consultant/api/session/v1/upcoming`
   需要 header `x-con-session-token: <sessionToken>`，sessionToken 存在页面 localStorage 里。
   如果这个接口不通，退回用 `moli fetch` 打开 `https://consultant.tutorabcglobal.com.hk/views/portal/mySession/index.html` 再 `--eval` 提取页面上的课表 DOM。

3. **工具签名**：
   ```
   tutorabc_upcoming({ days?: number })
   ```
   `days` 默认 7，范围 1–30。
   返回：`{ ok: boolean, sessions: [{ sessionSn, startTime, studentName, materialTitle, materialId }], note?: string }`

4. **错误处理**：网络失败、登录过期、接口改版都要**返回结构化错误而不是抛异常**，让我能在对话里看到发生了什么。

5. **不要做的事**：
   - 不要读写、提交任何进度报告（那是下一步）
   - 不要引入除 moli 以外的外部依赖
   - 不要碰我的密码

### 请交付

1. 一个可安装的 bundle，能被 `plugin_manager` 的 `install_bundle` 装进 `web` profile（本地目录形式即可，不必发布 npm）
2. 装好后告诉我怎么在普通会话里调用这个工具验证
3. 如果我需要手动做什么（比如先登录一次），明确列出步骤

---

## 给 Creator 的原话（复制到此为止）

---

## 我这边（用户）需要你知道的判断依据

这个需求刻意压到最小，目的是验证三件事，任何一件不成立就退回 skill 方案：

| 验证点 | 为什么重要 |
|---|---|
| bundle 能否顺利装进 profile 并生效 | 决定插件路线是否可行 |
| 工具能否在 Host 进程里调 moli | 决定能否绕开 bash 沙箱 |
| 登录态复用是否稳定 | 决定整个自动化是否成立 |

## 已知风险（提前告知 Creator 也没用，但你要心里有数）

- TutorABC 的 `sessionToken` 今天已经过期（我实测过，报告页会跳登录）。所以**第一次验证大概率会撞上"请先登录"**，这本身也是有效结果——说明持久化机制能正确报告过期。
- `upcoming` 接口是我从页面 JS 里翻出来的，**没有端到端验证过**。如果它需要额外参数，工具应当报错而不是静默失败。
