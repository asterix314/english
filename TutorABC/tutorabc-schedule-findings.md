# TutorABC 课表接口排查简报（给另一个会话看）

> 来源：2026-11-16 00:40–01:00 的实测。本会话**没有改动** `dsh-tutorabc-lesson` 的任何源码；
> 期间 `lib/` 下多个文件被另一会话并发改写（mtime 00:51–00:57），请以磁盘当前内容为准。
> 所有结论都是打真实接口得来的，不是看代码猜的。

## 1. 接口（最重要）

**课表接口不是 `/consultant/api/session/v1/upcoming`**，那个接口实测永远返回
`{"code":200,"data":false,"success":true,"message":"处理成功"}`，拿不到任何课。

真正的接口（从页面 JS `views/portal/mySession/index.js` 里翻出来并端到端验证）：

```
POST https://consultant-api.tutorabcglobal.com.hk/css/consultantSession/getSessionSchedule
headers: { content-type: application/json, x-con-session-token: <sessionToken> }
body:    { "queryDate": "YYYY/MM/DD 00:00:00", "token": "zvz8hEHrZw4%3d" }
```

- **不要带 `/consultant` 前缀**：带前缀返回 404（`path: /css/consultantSession/getSessionSchedule`），不带才 200。
  注意 `/api/login`、`/api/progressreport/*` 那组是在 `/consultant` 下面的，两组别混用同一个 base。
- `token: "zvz8hEHrZw4%3d"` 是页面 JS 里写死的站点常量（`module 17` 的默认值），不是凭据。
  实测 body 里带不带它都能成功，但照着站点发最稳。
- **`queryDate` 只查那一天**，格式 `YYYY/MM/DD 00:00:00`（斜杠 + 空格 + 秒）。查未来 N 天要按天循环。
- 回包：`{ success:true, code:200, message:"Successfully processed", data:[...] }`。

### 限频（坑）

连续无间隔按天请求，第 5 次左右开始随机返回 `{"success":false,"code":1030,"message":"Requests are too frequent"}`
（8 次连发实测：前 4 次 200，第 5 次 1030，后面又恢复。**不是硬上限，是速率限制**）。
每次请求之间加 ~1200–1300ms 延时后，7 天全部 200。按天循环时务必加间隔 / 对 1030 重试。

### 登录态

`sessionToken` 从页面 `localStorage.getItem('sessionToken')` 读（cookie 里也有同名值可兜底）。
profile：`/home/zch/.dsh/tutorabc-profile`。该目录在 bash 沙箱里**只读**（moli 报
`Read-only file system` 无法拿 profile lock），但 Host 进程里跑的插件工具能正常用；
排查时我是 `cp -a` 一份到工作区再调 moli 的。

## 2. 回包字段与最大的坑

`data[]` 里每个元素（单节课/单个时段）长这样：

```json
{
  "sessionStartDateTime": "2026/11/16 08:30:00",
  "displayStartDateTime": "08:30",
  "sessionDateTimeSpanGTM8": 1794789000000,
  "sessionKindAbbreviation": "[Booked]",
  "sessionStatus": 4,
  "sessionPeriod": 30,
  "sessionSn": "",
  "sn": "78920445",
  "materialSn": 0,
  "materialTitle": "",
  "sstNumber": -1000,
  "sessionLocation": 1,
  "classType": 0
}
```

- **`sn` 是排课行 id，`sessionSn` 才是「课程 id」**。别把 `sn` 当 sessionSn 用。
- `sessionStatus` 文案映射（页面 JS `module` 里）：`1 Start/In Session / 2 Done /
  3 Unfilled Report / 4 Booked / 5 Switched / 6 Reserved(LVP only) / 7 Scheduled / 8 HasCheckIn`。
- `getSessionContent` 用整个 session 对象作 body，能回详情（含 `displayDate`、
  `sessionStartTime` = `2026/11/16 08:30:00`、`sessionEndTime`、`canShowMaterial` 等）。
- `getClientList` 用同一对象作 body：**`sessionSn` 为 `""` 时返回 `data:[]`**；
  传 `sn`（如 `{sn:"78920445"}`）会报 `code:500 Processing failed`。学生名要等真课被预约后才拿得到。
- `getSessionScheduleByMonth` 我试 `{queryDate:...}` 返回 500，参数不对，没继续查。

### 归一化时要小心的字段映射

- `startTime` **优先用 `sessionStartDateTime`**（`YYYY/MM/DD HH:mm:ss`，能解析成时间戳）。
  若用了 `displayStartDateTime`（只有 `08:30`），`parseTime()` 会 `Date.parse` 出 NaN，
  `withinDays()` 会因为「解析不出来就保留」而全部留下，但排序会失效。
  现有 `normalizeSession()` 的候选列表里**没有 `sessionStartDateTime`**，也没有 `sn`，建议补上。
- `materialId` ← `materialSn`（0 表示无课件）。
- `studentName` 接口里没有，DOM 兜底在「没真课」时也取不到（页面显示 `No Booking For this Date`）。

### 「[Booked] 到底是不是真课」

页面 JS 里 `sessionStatus===4` 显示为 `Booked`，`sessionKindAbbreviation` 是 `[Booked]`。
但 `sessionSn=""` / `materialSn=0` / `sstNumber=-1000` / `getClientList` 空 / `getSessionContent.canShowMaterial=false`
——这一组更像是**可预约但还没被学生约走的空档**，不是已排定的课。
当前代码 `flattenDays()` 用 `sessionSn !== ''` 过滤，这 62 个时段会被全部丢掉，输出「没有已排定的课程」。
这个判断我不敢打包票：**建议在有真实学生预约的日子再抓一次**，确认真课的
`sessionSn` 长什么样、以及 `[Booked]` 是否也用于真课。别把过滤规则写死。

## 3. 实测数据（未来 7 天，2026-11-16 ~ 11-22，GMT+8）

按天各发一次请求（加了延时，全部 200），共 **62 个时段**，全部是
`sessionStatus=4 [Booked]` / `sessionSn=""` / `materialSn=0` / 无学生名 / 无课件标题。

| 日期 | 星期 | 时段数 | 时间范围 | 排课 sn（去重） |
|---|---|---|---|---|
| 11-16 | 一 | 10 | 08:30–12:00、21:30–22:00 | 78920445 / 78920447 |
| 11-17 | 二 | 10 | 08:30–12:00、21:30–22:00 | 78920449 / 78920451 |
| 11-18 | 三 | 10 | 08:30–12:00、21:30–22:00 | 78920453 / 78920455 |
| 11-19 | 四 | 10 | 08:30–12:00、21:30–22:00 | 78920457 / 78920459 |
| 11-20 | 五 | 10 | 08:30–12:00、21:30–22:00 | 78920461 / 78920463 |
| 11-21 | 六 | 6 | 19:30–22:00 | 78920465 |
| 11-22 | 日 | 6 | 19:30–22:00 | 78920467 |

注：11-16 08:30–12:00 是 8 个连续 30 分钟格（每 30 分钟一个），21:30/22:00 是另外 2 个。
`tutorabc_upcoming` 首次失败后 DOM 兜底给出的「10 节课」就是 11-16 这一天，和接口对得上。

## 4. 待解决 / 给改代码会话的清单

1. **核对 `API_ROOT`**：当前 `lib/moli.js` 已改成不带 `/consultant`（正确），
   但 `lib/loginscript.js` 和 `lib/login.js` 都用 `API_ROOT + '/api/login'` 和
   `API_ROOT + SCHEDULE_PATH`。`/api/login` 实测两个 URL 都返回 200，但站点原本走的是
   `/consultant/api/login`，**建议登录相关改回显式的 `CONSULTANT_API_ROOT`**，避免哪天网关收紧。
2. **按天循环加延时**：当前 `lib/pagescript.js` 的循环里没有 `sleep`，7 连发必撞 1030。
   加 ~1200ms 间隔，或对 `code===1030` 退避重试。
3. **`normalizeSession` 补字段**：`sessionStartDateTime`（完整时间）、`sn`（排课行 id，
   至少留作 debug 用）。`startTime` 别用 `displayStartDateTime` 当唯一来源。
4. **别用 `sessionSn !== ''` 当唯一真课判据**，先在有真实预约的日子验证一次再定。
5. **学生名 / materialTitle / materialId**：空档期天然为空，DOM 兜底也拿不到。
   这是数据源现状，不是 bug；要等真课被预约。
6. **Host 里跑的还是旧代码**：插件是 symlink 进 `~/.dsh/profiles/web/node_modules/` 的，
   源码改了但 Host 进程缓存没刷新前，`tutorabc_upcoming` 工具仍返回旧接口的结果
   （`data:false` → 退回 DOM → 只有时间没有 sessionSn）。改完需重载/重启会话才能验证。
7. **本会话清理了所有 `.diag-*` 临时文件**（含 profile 副本），没动 `lib/` 任何文件。

## 5. 复现命令（bash 沙箱里，profile 目录只读要先复制）

```bash
cp -a /home/zch/.dsh/tutorabc-profile /home/zch/work/TutorABC/.diag-profile
./bin/moli fetch -P .diag-profile -t 60000 -L error \
  --wait domcontentloaded --delay-ms 500 --disable-js --eval-file - \
  'https://consultant.tutorabcglobal.com.hk/views/portal/mySession/index.html'
```

stdin 里的脚本：读 `localStorage.sessionToken` → `fetch` 上面的 getSessionSchedule →
`JSON.stringify` 结果。开 `--trace-network --dump json` 可以直接看到页面自己发的
`getSessionSchedule` / `getSessionContent` / `getClientList` 三个请求。
