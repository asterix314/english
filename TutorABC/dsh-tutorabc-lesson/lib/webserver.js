// 报告页面的 Web 服务：静态页 + 几个 JSON 接口。
//
// 路由都在 /tutorabc-report 下：
//   GET  /tutorabc-report/                 表单页面
//   GET  /tutorabc-report/api/sessions     近期课表（给下拉框用）
//   GET  /tutorabc-report/api/report?sessionSn=  读表单现有内容 + 学生档案
//   POST /tutorabc-report/api/draft        AI 起草：抓素材+档案，返回建议值
//   POST /tutorabc-report/api/material     下载备课资料（图片+学生信息+备注）到 web/data/
//   GET  /tutorabc-report/data/<sn>/...    已下载的静态文件（图片 / .md）
//   POST /tutorabc-report/api/submit       提交（必须带 confirm:true）
//
// 页面是纯静态 HTML/JS，不依赖构建工具，改完刷新即可。
import { readFileSync, existsSync, statSync } from 'node:fs'
import { extname, join, normalize, sep } from 'node:path'
import { fileURLToPath } from 'node:url'

const ROOT = fileURLToPath(new URL('..', import.meta.url))
const WEB_DIR = join(ROOT, 'web')
const DATA_DIR = join(WEB_DIR, 'data')
export const BASE = '/tutorabc-report'

const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.md': 'text/markdown; charset=utf-8',
  '.svg': 'image/svg+xml',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.mp3': 'audio/mpeg',
  '.wav': 'audio/wav',
  '.m4a': 'audio/mp4',
  '.aac': 'audio/aac',
  '.ogg': 'audio/ogg',
  '.webm': 'audio/webm',
}

export function sendJson(res, status, body) {
  res.writeHead(status, { 'content-type': 'application/json; charset=utf-8', 'cache-control': 'no-store' })
  res.end(JSON.stringify(body))
}

export async function readJson(req) {
  const chunks = []
  let size = 0
  for await (const chunk of req) {
    size += chunk.length
    if (size > 2_000_000) {
      const err = new Error('请求体过大')
      err.status = 413
      throw err
    }
    chunks.push(chunk)
  }
  if (chunks.length === 0) return {}
  try {
    return JSON.parse(Buffer.concat(chunks).toString('utf8'))
  } catch {
    const err = new Error('请求体不是合法 JSON')
    err.status = 400
    throw err
  }
}

// 只放行 web 目录内的文件，拒绝 .. 和隐藏文件
function safeFile(rel) {
  if (rel.split('/').some((p) => p === '' ? false : p.startsWith('.'))) return null
  const file = normalize(join(WEB_DIR, rel))
  if (!file.startsWith(WEB_DIR + sep)) return null
  if (!existsSync(file) || !statSync(file).isFile()) return null
  return file
}

export function serveStatic(res, rest) {
  const rel = rest === '/' || rest === '' ? 'index.html' : rest.slice(1)
  const file = safeFile(rel)
  if (!file) {
    res.writeHead(404, { 'content-type': 'text/plain; charset=utf-8' })
    res.end('not found')
    return
  }
  const type = MIME[extname(file).toLowerCase()] || 'application/octet-stream'
  res.writeHead(200, { 'content-type': type, 'cache-control': 'no-store' })
  res.end(readFileSync(file))
}

// 服务下载到 web/data/ 下的备课资料（图片 / .md）。
// rest 形如 '/data/<sessionSn>/slide-01.jpg'。只放行 DATA_DIR 内的文件，拒绝 .. 和隐藏文件。
export function serveData(res, rest, req) {
  const rel = rest.slice('/data/'.length)
  const parts = rel.split('/').filter((p) => p !== '')
  if (parts.length === 0 || parts.some((p) => p.startsWith('.') || p === '..' || p.includes('\\'))) {
    res.writeHead(404, { 'content-type': 'text/plain; charset=utf-8' })
    res.end('not found')
    return
  }
  const file = normalize(join(DATA_DIR, rel))
  if (!file.startsWith(DATA_DIR + sep) || !existsSync(file) || !statSync(file).isFile()) {
    res.writeHead(404, { 'content-type': 'text/plain; charset=utf-8' })
    res.end('not found')
    return
  }
  const type = MIME[extname(file).toLowerCase()] || 'application/octet-stream'
  const data = readFileSync(file)
  // 音频需要支持 Range（拖动进度条）；浏览器发 Range 时回 206 + Content-Range。
  const range = req && typeof req.headers?.range === 'string' ? req.headers.range : ''
  const m = /^bytes=(\d*)-(\d*)$/.exec(range.trim())
  if (m && (m[1] !== '' || m[2] !== '')) {
    const total = data.length
    let start = m[1] === '' ? Math.max(0, total - Number(m[2])) : Number(m[1])
    let end = m[2] === '' ? total - 1 : Number(m[2])
    if (!Number.isFinite(start) || !Number.isFinite(end) || start > end || start >= total) {
      res.writeHead(416, { 'content-range': `bytes */${total}` })
      res.end()
      return
    }
    end = Math.min(end, total - 1)
    res.writeHead(206, {
      'content-type': type,
      'content-range': `bytes ${start}-${end}/${total}`,
      'accept-ranges': 'bytes',
      'content-length': end - start + 1,
      'cache-control': 'no-store',
    })
    res.end(req && req.method === 'HEAD' ? undefined : data.subarray(start, end + 1))
    return
  }
  res.writeHead(200, { 'content-type': type, 'accept-ranges': 'bytes', 'content-length': data.length, 'cache-control': 'no-store' })
  res.end(req && req.method === 'HEAD' ? undefined : data)
}
