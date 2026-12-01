// 页面脚本返回值 → 固定形状。
// tools.js 与 login.js 都要解析 moli 的 JSON 输出，放在这里避免各写一份。

export function parseJson(stdout) {
  try {
    return JSON.parse(String(stdout).trim())
  } catch {
    return null
  }
}

// 缺字段就补空，这样后面任何一步都不会因为某个字段没出现而崩掉。
export function asPage(raw) {
  const page = raw && typeof raw === 'object' ? raw : {}
  const list = (v) => (Array.isArray(v) ? v.filter((item) => typeof item === 'string' && item !== '') : [])
  return {
    token: typeof page.token === 'string' ? page.token : '',
    href: typeof page.href === 'string' ? page.href : '',
    rows: list(page.rows),
    students: list(page.students),
    materialTitle: typeof page.materialTitle === 'string' ? page.materialTitle : '',
    api: page.api && typeof page.api === 'object' ? page.api : null,
    // 新脚本按天回包：days = [{ date, status, json, raw, error }]
    days: Array.isArray(page.days) ? page.days : [],
    // 素材工具：幻灯片 base64 数组（与 materialFileList 同序）
    images: Array.isArray(page.images) ? page.images : [],
    // 学生档案（含历史报告与 TA 内部备注）
    client: page.client && typeof page.client === 'object' ? page.client : null,
    tokenSource: typeof page.tokenSource === 'string' ? page.tokenSource : '',
    error: typeof page.error === 'string' ? page.error : '',
  }
}
