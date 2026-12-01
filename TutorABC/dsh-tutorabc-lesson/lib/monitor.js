// AI 调用监视器：记录讲稿生成/改编时发给模型的输入和模型返回。
// 内存环形缓冲，前端页面定时拉取；图片 payload 只记数量/大小，不记 base64 正文，避免刷屏。
import { randomUUID } from 'node:crypto'

const MAX = 60 // 保留最近 60 条
const entries = []

function push(entry) {
  entries.push({ id: randomUUID(), ts: new Date().toISOString(), ...entry })
  if (entries.length > MAX) entries.splice(0, entries.length - MAX)
}

// 把 llm.stream 的 messages 转成可阅读的日志（图片折叠成摘要）
export function summarizeMessages(messages = []) {
  return messages.map((m) => {
    const parts = Array.isArray(m.content) ? m.content : [{ type: 'text', text: String(m.content ?? '') }]
    return {
      role: m.role,
      parts: parts.map((p) => {
        if (p.type === 'image' || p.type === 'image_url') {
          const bytes = p.attachment?.bytes
          const size = bytes ? ` ${Math.round(bytes / 1024)}KB` : ''
          return { type: 'image', text: `[图片${size}${p.attachment?.name ? ' ' + p.attachment.name : ''}]` }
        }
        if (p.type === 'text') return { type: 'text', text: p.text }
        return { type: p.type || 'unknown', text: typeof p.text === 'string' ? p.text : JSON.stringify(p) }
      }),
    }
  })
}

export function logCall({ purpose, provider, model, supportsImages, system, messages, error }) {
  push({ kind: 'call', purpose, provider, model, supportsImages, system: system || '', messages: summarizeMessages(messages), error: error || '' })
}

export function logResult({ purpose, provider, model, raw, pages, ok }) {
  push({ kind: 'result', purpose, provider, model, raw: String(raw || '').slice(0, 20000), pages: pages ?? null, ok })
}

export function listEntries() {
  return entries.slice()
}

export function clearEntries() {
  entries.length = 0
}

// 素材结构诊断（刷新资料时记录），帮助确认站点到底把音频放在哪个字段。
export function logRawMaterial({ sessionSn, fileKeysSample, audioByPage, audioCaptured }) {
  push({
    kind: 'material',
    purpose: 'material-preview',
    sessionSn,
    fileKeysSample,
    audioByPage,
    audioCaptured,
  })
}
