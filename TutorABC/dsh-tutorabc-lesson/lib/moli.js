// 找 moli、用持久化 profile 打开课表页、把结果端上来。
// 只依赖 Node 内置能力（child_process / fs / os / path），不引入任何外部包。
import { spawn } from 'node:child_process'
import { accessSync, constants, mkdirSync } from 'node:fs'
import { homedir } from 'node:os'
import { join } from 'node:path'

export const HOME =
  process.env.DSH_HOME && process.env.DSH_HOME.trim() !== '' ? process.env.DSH_HOME : join(homedir(), '.dsh')

// 期望的登录态目录：一个 moli profile 目录，不存密码。
export const PREFERRED_PROFILE_DIR =
  (process.env.TUTORABC_PROFILE_DIR || '').trim() || join(HOME, 'tutorabc-profile')

// Host 进程可能跑在 workspace-write 沙箱里，写不进 ~/.dsh。
// 这里实际能用的目录由 resolveProfileDir() 探测，登录提示要跟着它走，否则用户会把登录态存错地方。
let profileDirCache = null

export function resolveProfileDir(cwd = process.cwd()) {
  if (profileDirCache !== null) return profileDirCache
  // 登录态必须放在一个固定位置：用户照着提示登录一次，之后每次调用都要能找到同一份。
  // 早先按 cwd 探测可写目录，但 Host 进程与用户 shell 的 cwd 不同，
  // 用户会把登录态写到一个工具读不到的地方 —— 所以这里只用固定候选，不跟 cwd 走。
  const candidates = [
    PREFERRED_PROFILE_DIR,
    join(HOME, 'tutorabc-profile'),
    join(process.env.TMPDIR || '/tmp', 'tutorabc-profile'),
  ]
  for (const dir of candidates) {
    try {
      mkdirSync(dir, { recursive: true })
      accessSync(dir, constants.W_OK)
      profileDirCache = dir
      return dir
    } catch {
      continue
    }
  }
  // 都不行就还回首选目录，让 moli 自己报错（错误会被结构化返回）
  profileDirCache = PREFERRED_PROFILE_DIR
  return profileDirCache
}

export const SESSION_PAGE = 'https://consultant.tutorabcglobal.com.hk/views/portal/mySession/index.html'
export const LOGIN_PAGE = 'https://consultant.tutorabcglobal.com.hk/views/portal/login/index.html'
// 课表接口在 API 主机的根上，不带 /consultant 前缀（实测：带前缀 404，不带 200）。
// 注意 /api/progressreport/* 那组接口才在 /consultant 下面，两者别混。
export const API_ROOT = 'https://consultant-api.tutorabcglobal.com.hk'
// 进度报告接口专用前缀
export const CONSULTANT_API_ROOT = 'https://consultant-api.tutorabcglobal.com.hk/consultant'
// 老的 ASP 系统页面（progress report 表单在这里，不在 API 主机上）
export const CONSULTANT_SYSTEM = 'https://consultant.tutorabcglobal.com.hk/ConsultantSystem'
export const SCHEDULE_PATH = '/css/consultantSession/getSessionSchedule'
// 站点自己每个 POST body 都带的固定串（页面 JS 里的常量），不是用户名密码
export const API_SALT = 'zvz8hEHrZw4%3d'
// 报告页 URL 里要带的 conSn：站点把顾问编号编码成固定串（里面的 "=" 必须原样保留）。
// 它不随课程变化，是账号级常量，所以不暴露给用户在表单里改；
// 需要换账号时可用 TUTORABC_CONSN 环境变量覆盖。
export const DEFAULT_CONSN = (process.env.TUTORABC_CONSN || '').trim() || 'zMzEzMjRDZxMDN=c'

// 传给 moli 的环境变量：从 process.env 复制一份，但剔掉凭据。
// 默认 spawn 会继承整个 process.env，那样密码会出现在 moli 子进程的环境里
// （`/proc/<pid>/environ`、`ps e` 都能看到），等于把风险从对话搬到了进程表。
// 凭据本身只通过 stdin 里的页面脚本进入浏览器，不需要经过环境变量。
const CREDENTIAL_KEYS = ['TUTORABC_EMAIL', 'TUTORABC_PASSWORD']

export function childEnv() {
  const env = {}
  for (const [key, value] of Object.entries(process.env)) {
    if (CREDENTIAL_KEYS.includes(key)) continue
    env[key] = value
  }
  return env
}

const MOLI_CANDIDATES = [
  (process.env.TUTORABC_MOLI || '').trim(),
  'moli',
  join(homedir(), '.local', 'bin', 'moli'),
  join(homedir(), 'work', 'TutorABC', 'bin', 'moli'),
].filter((candidate) => candidate !== '')

function probeBinary(path) {
  return new Promise((resolve) => {
    let settled = false
    let child
    try {
      child = spawn(path, ['--version'], { stdio: ['ignore', 'pipe', 'ignore'], env: childEnv() })
    } catch {
      return resolve(false)
    }
    const finish = (ok) => {
      if (settled) return
      settled = true
      clearTimeout(timer)
      resolve(ok)
    }
    const timer = setTimeout(() => {
      try {
        child.kill('SIGKILL')
      } catch {}
      finish(false)
    }, 6000)
    child.on('error', () => finish(false))
    child.on('exit', (code) => finish(code === 0))
  })
}

// 依次试 TUTORABC_MOLI、PATH 上的 moli、~/.local/bin、~/work/TutorABC/bin
export async function resolveMoli() {
  for (const candidate of MOLI_CANDIDATES) {
    if (candidate.includes('/')) {
      try {
        accessSync(candidate, constants.X_OK)
      } catch {
        continue
      }
    }
    if (await probeBinary(candidate)) return candidate
  }
  return null
}

// 跑一次 moli fetch。脚本从 stdin 读（--eval-file - 或直接脚本），避免命令行长度与转义问题。
// 永远 resolve，不 reject：{ ok, stdout, stderr } 或 { ok:false, error, stderr }
function run(moliPath, args, stdin, timeoutMs) {
  return new Promise((resolve) => {
    let child
    try {
      child = spawn(moliPath, args, { stdio: ['pipe', 'pipe', 'pipe'], env: childEnv() })
    } catch (e) {
      return resolve({ ok: false, error: `无法执行 moli：${e.message}`, stderr: '' })
    }

    let stdout = ''
    let stderr = ''
    let settled = false
    const finish = (value) => {
      if (settled) return
      settled = true
      clearTimeout(timer)
      resolve(value)
    }
    const timer = setTimeout(() => {
      try {
        child.kill('SIGKILL')
      } catch {}
      finish({ ok: false, error: `moli 超过 ${Math.round(timeoutMs / 1000)} 秒没有返回`, stderr: stderr.slice(-600) })
    }, timeoutMs)

    child.stdout.on('data', (chunk) => {
      stdout += chunk.toString('utf8')
      if (stdout.length > 6_000_000) {
        try {
          child.kill('SIGKILL')
        } catch {}
        finish({ ok: false, error: 'moli 输出过大，已中止', stderr: '' })
      }
    })
    child.stderr.on('data', (chunk) => {
      stderr += chunk.toString('utf8')
      if (stderr.length > 60_000) stderr = stderr.slice(-30_000)
    })
    child.on('error', (e) => finish({ ok: false, error: `无法执行 moli：${e.message}`, stderr: '' }))
    child.on('exit', (code, signal) => {
      if (settled) return
      if (code !== 0) {
        const reason = signal ? `被信号 ${signal} 终止` : `退出码 ${code}`
        return finish({ ok: false, error: `moli 没有跑完（${reason}）`, stderr: stderr.trim().slice(-800) })
      }
      if (stdout.trim() === '') return finish({ ok: false, error: 'moli 没有输出任何内容', stderr: stderr.trim().slice(-800) })
      finish({ ok: true, stdout: stdout.trim(), stderr: stderr.trim().slice(-800) })
    })

    if (stdin !== null && child.stdin.writable) child.stdin.end(stdin)
  })
}

const baseArgs = (timeoutMs) => ['fetch', '-P', resolveProfileDir(), '-t', String(Math.max(15_000, timeoutMs - 20_000)), '-L', 'error']

// 在页面里跑一段表达式，拿它的返回值（JSON）。
// 主用 --disable-js：站点自己的脚本会在鉴权失败时改写 history / 跳登录页，
// 求值上下文会因此丢掉（moli 报 "Runtime.evaluate is no longer pending"）。
export function runEval(
  moliPath,
  expression,
  { disablePageJs = true, wait = 'domcontentloaded', delayMs = 500, timeoutMs = 90_000, page = SESSION_PAGE, extraArgs = [] } = {},
) {
  const args = baseArgs(timeoutMs)
  args.push('--wait', wait)
  if (delayMs > 0) args.push('--delay-ms', String(delayMs))
  if (disablePageJs) args.push('--disable-js')
  for (const arg of extraArgs) args.push(arg)
  args.push('--eval-file', '-', page)
  return run(moliPath, args, expression, timeoutMs)
}

// 会跑页面 JS 的 HTML 快照，用于页面脚本返回不可解析时从渲染后的课表 DOM 里兜底。
// 不设 --wait-selector：登录过期时页面会换成登录框，等选择器会白等到超时。
export function runHtmlDump(moliPath, { wait = 'domstable', delayMs = 1500, timeoutMs = 75_000 } = {}) {
  const args = baseArgs(timeoutMs)
  args.push('--wait', wait)
  if (delayMs > 0) args.push('--delay-ms', String(delayMs))
  args.push('--dump', 'html', SESSION_PAGE)
  return run(moliPath, args, null, timeoutMs)
}
