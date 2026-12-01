# Creator mode 需求：登录态打通（tutorabc_login）

> 用法：新建会话 → 选 **Creator mode** → 粘贴下面「给 Creator 的原话」。
> 这份需求基于实测，不是猜测。请按实测结论写，不要按 moli 文档的直觉写。

---

## 给 Creator 的原话（从这里开始复制）

请在我已安装的 `dsh-tutorabc-lesson` 插件（`~/work/TutorABC/dsh-tutorabc-lesson`，已 link 进 web profile）里**新增一个工具 `tutorabc_login`**，把登录态打通。

先读现有代码：`lib/moli.js`、`lib/tools.js`、`lib/pagescript.js`、`lib/upcoming.js`。新增工具要和现有代码风格一致（原始 JSON Schema、结构化错误、不抛异常）。

### 我实测出来的关键事实（请以此为准）

我今晚在 `moli 1.1.24` 上逐条测过，结论如下：

1. **moli 能完整渲染 TutorABC 登录页**，表单是 Vue 的，三个输入框：email(text)、password(password)、agree 复选框，按钮文案 `Login`。
2. **程序化填表可行**。用原生 `HTMLInputElement.prototype.value` setter + 派发 `input`/`change` 事件，Vue 的 v-model 能正确接收（实测 `vueModelWorks: true`）。直接赋值 `.value` 不行。
3. **cookie 能跨进程持久化，localStorage 不能**。
   - 用 `--profile-dir` 写 `document.cookie`，下一次独立 `moli fetch` 能读到（实测通过）。
   - 写 `localStorage`，下一次读是 `null`（实测失败）。**所以不要把登录态寄托在 localStorage 上**——尽管站点自己把 `sessionToken` 存在 localStorage 里。
4. **`--cookie-jar` 导出是空的**。moli 把 cookie 存在 profile 内部（`partitions/default/cookies.sqlite`），不往 jar 里写。所以「导出 jar 再导入」这条路不通，**不要设计成依赖 cookie-jar 的流程**。
5. **页面内 XHR 打 API 可行**。在登录页上下文里 `XMLHttpRequest` POST 到 `https://consultant-api.tutorabcglobal.com.hk/consultant/api/session/v1/upcoming`，带 `x-con-session-token` 头，能正常拿到 JSON 响应（假 token 返回 `10502 鉴权失败:登录超时`，证明链路通）。
6. **从 Edge 导入 cookie 这条路不要做**。实测：Edge 开着时 `Network/Cookies` 被独占锁，WSL 读不了，**连 Windows 自己的 PowerShell 都 `Copy-Item` 失败**（36 个 msedge 进程）。`--chrome-crypto-key system` 也卡在同一个文件锁上，根本轮不到 DPAPI。

### 请实现

**工具签名**：`tutorabc_login({ force?: boolean })`

**凭据来源（重要，不要设计成参数）**：
email 和 password **一律从环境变量读取**，不作为工具参数，也不出现在对话里：
- `TUTORABC_EMAIL`
- `TUTORABC_PASSWORD`

工具被调用时若这两个变量缺失或为空，直接返回 `{ ok: false, note: '未设置 TUTORABC_EMAIL / TUTORABC_PASSWORD 环境变量' }`，不要尝试交互式索取，也不要在 note 里输出它们的值（哪怕部分遮蔽也不行，只说明「已设置/未设置」）。

**行为**：

1. 先检查现有 profile 里的登录态是否还有效（复用 `lib/upcoming.js` 那套判断，或直接打一次 `upcoming` 看是否 10502）。有效就**直接返回成功，不做任何登录动作**（除非 `force: true`）。
2. 无效则执行登录：
   - 用 `moli fetch -P <profileDir>` 打开登录页；
   - 通过 `--eval-file` 注入脚本：用原生 setter 填 email/password，勾选 agree 复选框，点 `Login`；
   - **凭据如何安全地进入页面脚本**：不要把密码拼进命令行参数（`ps` 可见），也不要写进 profile 目录里的文件。用 stdin 把脚本喂给 `--eval-file -`，脚本内容里内联凭据，moli 进程结束后内存即释放；如果做不到 stdin，就写临时文件并在 `finally` 里立即删除（`unlink`），权限 `0600`。
   - 等待登录完成（建议 `--wait-script` 等 `localStorage.getItem('sessionToken')` 非空，或等页面跳转离开 login）；
   - **登录成功后，立刻把 `sessionToken` 同时写进 cookie**（`document.cookie = 'sessionToken=<v>; path=/; max-age=...'`），因为只有 cookie 能跨进程持久化。同时保留 localStorage 里的（站点自己要用）。
3. 返回：`{ ok: boolean, method: 'reused'|'fresh', note?: string }`

**安全要求（重要）**：

- **密码不能出现在任何日志、错误信息、返回值的 note 里**。如果登录失败，返回的错误信息只能描述状态（如「密码错误」「需要验证码」），不要回显密码。
- 不要把密码写进 profile、文件、或命令行参数（命令行参数在 `ps` 里可见）。用 `--eval-file` 从 stdin 或临时文件传入，用完即删。
- 登录失败时（errorCode 6 = 需要验证码），返回明确提示让用户去网页手动登录，**不要尝试破解验证码**。

**错误处理**：

- 网络失败、moli 找不到、页面结构变化 → 都返回 `{ ok: false, note: ... }`，不抛异常。
- 如果检测到需要验证码，note 里要说清楚：「本次登录需要验证码，请在浏览器里手动登录一次，或稍后重试」。

### 已知风险，请在设计里考虑

- 站点有 `devicecheck` 接口（`/v1/devicecheck/userSn/.../result`），换设备登录可能被风控。如果登录后立刻 10502，note 里提示可能是设备验证问题。
- 登录页可能改版。填表脚本要能容忍字段顺序变化（按 `placeholder` 或 `type` 找，不要按下标硬编码）。
- 验证码出现时（`showCodeImg`），说明这次登录被要求人机验证，自动登录到此为止。

### 交付

1. 新增 `lib/login.js`，在 `lib/tools.js` 里注册 `tutorabc_login`
2. 更新 README 的「第一次使用」章节
3. 告诉我怎么验证：需要我提供什么、预期看到什么

---

## 给 Creator 的原话（复制到此为止）

---

## 补充：这个工具做完之后，密码怎么给我

已改为环境变量方案（见上）。用户会在启动 DSH 前设置：

```bash
export TUTORABC_EMAIL='asterix314@163.com'
export TUTORABC_PASSWORD='<密码>'
dsh --profile web
```

这样密码**不经过对话、不进模型上下文**，只存在于 Host 进程的环境里。工具只读不写、不打印。

需要注意的残留风险（写进 README 提醒用户）：
- 环境变量对子进程可见。工具调 moli 时如果直接继承 `process.env`，密码会出现在 moli 进程的环境里。**请显式构造传给 moli 的环境变量，剔掉这两个键**，只把凭据通过 stdin/脚本传进去。
- 用户把 `export` 写进 `~/.bashrc` 会留明文。README 里建议用一次性 `export`，或从密钥管理工具注入。
