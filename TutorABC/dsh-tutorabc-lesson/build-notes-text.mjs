// 导出「纯文字讲稿」——不含任何幻灯片图片，适合放在真实课件旁边对照看。
// 输出两种：
//   1) 单文件自包含 HTML（无图片、无网络、file:// 可开），一页一页可折叠/跳转
//   2) 纯 Markdown（方便贴进笔记软件 / 打印）
// 用法：node build-notes-text.mjs <sessionSn> [输出目录]
import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs'
import { join } from 'node:path'
import { fileURLToPath } from 'node:url'

const ROOT = fileURLToPath(new URL('.', import.meta.url))
const DATA = join(ROOT, 'web', 'data')
const sn = String(process.argv[2] || '').replace(/[^0-9A-Za-z_-]/g, '')
if (!sn) { console.error('用法: node build-notes-text.mjs <sessionSn> [输出目录]'); process.exit(1) }
const dir = join(DATA, sn)
if (!existsSync(dir)) { console.error('找不到课程目录:', dir); process.exit(1) }
const outDir = process.argv[3] ? join(process.cwd(), process.argv[3]) : dir
mkdirSync(outDir, { recursive: true })

const meta = JSON.parse(readFileSync(join(dir, 'meta.json'), 'utf8'))
const script = existsSync(join(dir, 'script.json')) ? JSON.parse(readFileSync(join(dir, 'script.json'), 'utf8')) : null
const studentMd = existsSync(join(dir, 'student.md')) ? readFileSync(join(dir, 'student.md'), 'utf8') : ''
const notesMd = existsSync(join(dir, 'notes.md')) ? readFileSync(join(dir, 'notes.md'), 'utf8') : ''
const slideCount = Number(meta.slideCount) || (meta.slides ? meta.slides.length : 0)
const pages = script?.pages || []
const pageOf = (n) => pages.find((p) => Number(p.slide) === n) || null

const esc = (s) => String(s == null ? '' : s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]))
const hasGuide = notesMd.trim() && !/没有教师备注|no teacher/i.test(notesMd)

// 教师备注按 "## P<n>" 拆成逐页文本，这样每页只带自己那一段，
// 而不是把整份 notes.md 重复贴到每一页（那会让导出文件膨胀十几倍）。
const guideByPage = {}
if (hasGuide) {
  const parts = notesMd.split(/^## P(\d+)\s*$/m)
  for (let i = 1; i + 1 < parts.length; i += 2) {
    guideByPage[Number(parts[i])] = String(parts[i + 1] || '').trim()
  }
}
const guideOf = (n) => guideByPage[n] || ''

// ---------- Markdown ----------
function md() {
  const L = []
  L.push(`# ${meta.title || 'Teaching Notes'}`, '')
  L.push(`- 学生：${meta.client ? meta.client.name : '—'} · 时长 ${Number(meta.duration) || 45} 分钟 · 共 ${slideCount} 页`)
  if (meta.description) L.push(`- ${meta.description}`)
  if (script?.meta?.overview) L.push('', '## 课程总览', '', script.meta.overview)
  if (script?.meta?.objectives?.length) L.push('', '### 教学目标', ...script.meta.objectives.map((o) => `- ${o}`))
  if (script?.meta?.audioTracks?.length) L.push('', '### 音频', ...script.meta.audioTracks.map((t) => `- P${t.page} · ${t.track} — ${t.purpose}`))
  L.push('', '---', '')
  for (let n = 1; n <= slideCount; n++) {
    const p = pageOf(n)
    L.push(`## P${n}${p ? ' · ' + (p.title || p.short || '') : ''}`, '')
    if (p) {
      const metaLine = [p.t0 != null ? `${p.t0}–${p.t1} min` : '', p.talk != null ? `学生说 ~${p.talk} min` : '', p.role || ''].filter(Boolean).join(' · ')
      if (metaLine) L.push(`*${metaLine}*`, '')
      if (p.say?.length) { L.push('**Say**', ''); for (const l of p.say) L.push(`- ${l}`); L.push('') }
      if (p.ask?.length) { L.push('**Ask**', ''); for (const a of p.ask) L.push(`- ${a.q}${a.wait ? `  ↳ ${a.wait}` : ''}`); L.push('') }
      if (p.cn) L.push(`> 中文：${p.cn}`, '')
      if (p.ipa?.length) L.push('**IPA**：' + p.ipa.map(([w, ipa]) => `${w} ${ipa}`).join(' · '), '')
      if (p.watch) L.push(`**Watch / correct**：${p.watch}`, '')
      if (p.notes) L.push(`**Notes**：${p.notes}`, '')
    } else {
      L.push('*(这一页没有讲稿)*', '')
    }
    const g = guideOf(n)
    if (g) L.push(`<details><summary>TutorABC teaching guides</summary>\n\n${g}\n\n</details>`, '')
  }
  if (studentMd.trim()) L.push('---', '', '## 学生档案', '', '```', studentMd.trim(), '```', '')
  return L.join('\n')
}

// ---------- HTML（单文件、无图片） ----------
function html() {
  const D = {
    title: meta.title || '', sub: meta.description || '', student: meta.client ? meta.client.name : '',
    sessionSn: sn, duration: Number(meta.duration) || 45, slideCount,
    overview: script?.meta?.overview || '', objectives: script?.meta?.objectives || [],
    audioTracks: script?.meta?.audioTracks || [],
    studentMd, notesMd: hasGuide ? notesMd : '',
    pages: Array.from({ length: slideCount }, (_, i) => pageOf(i + 1)),
    // 逐页教师备注：每页只带自己那一段
    guides: Array.from({ length: slideCount }, (_, i) => guideOf(i + 1)),
  }
  const json = JSON.stringify(D).replace(/<\/script/gi, '<\\/script')
  return `<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>${esc(D.title)} — Notes (text only)</title>
<style>
:root{color-scheme:light dark;--ink:#1a1a1a;--muted:#666;--line2:#dcdcdc;--bg:#f7f7f5;--card:#fff;
 --accent:#1565c0;--accent2:#0d47a1;--on-accent:#fff;--say-border:#b9cdf0;
 --ask-bg:#eef6ee;--ask-border:#6aa36a;--ask-fg:#2e6b2e;--cn-bg:#fff8e6;--cn-border:#e0b040;
 --watch-bg:#fdeeee;--watch-border:#d06060;--chip-bg:#eef4fb;--chip-border:#cfe0f2;
 --guide-bg:#f4f6f8;--guide-fg:#444;--guide-border:#8a8a8a;--surface:#fafafa;--nav:#fff;--hover:#f0f0f0;
 --font:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"PingFang SC","Microsoft YaHei",sans-serif}
@media (prefers-color-scheme:dark){:root{--ink:#e6e6e6;--muted:#9aa0a6;--line2:#383838;--bg:#161616;--card:#212121;
 --accent:#6ea8fe;--accent2:#8cbcff;--on-accent:#101418;--say-border:#3d5678;
 --ask-bg:#1e3323;--ask-border:#5f9665;--ask-fg:#a5d6a5;--cn-bg:#3a3320;--cn-border:#b8963f;
 --watch-bg:#3a2222;--watch-border:#b55c5c;--chip-bg:#1e2c3d;--chip-border:#31465f;
 --guide-bg:#262626;--guide-fg:#bdbdbd;--guide-border:#6a6a6a;--surface:#262626;--nav:#2a2a2a;--hover:#363636}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:15px/1.65 var(--font)}
.wrap{max-width:820px;margin:0 auto;padding:20px 22px 70px}
header{border-bottom:2px solid var(--accent);padding-bottom:10px;margin-bottom:14px}
h1{margin:0;font-size:20px;color:var(--accent2)}
.sub{color:var(--muted);font-size:13px;margin-top:3px}
.badge{color:var(--muted);font-size:12px}
.toolbar{display:flex;gap:8px;flex-wrap:wrap;margin:12px 0 18px}
.btn{font:600 12.5px var(--font);border:1px solid var(--line2);background:var(--nav);color:var(--ink);padding:5px 12px;border-radius:6px;cursor:pointer}
.btn:hover{background:var(--hover)}.btn.primary{background:var(--accent);border-color:var(--accent);color:var(--on-accent)}
.pill{font:600 12px var(--font);border:1px solid var(--line2);background:var(--nav);color:var(--ink);padding:4px 10px;border-radius:14px;cursor:pointer}
.pill.active{background:var(--accent);border-color:var(--accent);color:var(--on-accent)}
.overview{background:var(--card);border:1px solid var(--line2);border-radius:8px;padding:12px 16px;margin-bottom:16px}
.overview.collapsed .ov-body{display:none}
.overview h2{margin:0;font-size:14px;color:var(--accent2);cursor:pointer}
.ov-body p,.ov-body ul{font-size:13.5px}.ov-body ul{padding-left:22px}
.page{background:var(--card);border:1px solid var(--line2);border-radius:8px;margin-bottom:12px;overflow:hidden}
.page-head{display:flex;align-items:center;gap:10px;padding:9px 14px;cursor:pointer;user-select:none}
.page-head:hover{background:var(--surface)}
.page-head .num{font:700 13px var(--font);color:var(--accent2);min-width:30px}
.page-head .ttl{font-weight:600;font-size:14.5px;flex:1}
.page-head .meta{font-size:11.5px;color:var(--muted)}
.page-head .chev{color:var(--muted);transition:transform .15s}
.page.collapsed .chev{transform:rotate(-90deg)}
.page.collapsed .page-body{display:none}
.page-body{padding:2px 16px 14px}
.s-sec{margin:12px 0 3px;font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;color:var(--accent2)}
.s-say{margin:3px 0;padding-left:10px;border-left:3px solid var(--say-border)}
.s-ask{background:var(--ask-bg);border-left:3px solid var(--ask-border);border-radius:3px;padding:6px 10px;margin:5px 0}
.s-ask b{display:block;color:var(--ask-fg)}.s-ask span{font-size:12px;color:var(--muted)}
.s-cn{background:var(--cn-bg);border-left:3px solid var(--cn-border);padding:6px 10px;margin:5px 0}
.ipa-chip{display:inline-block;background:var(--chip-bg);border:1px solid var(--chip-border);border-radius:12px;padding:1px 9px;margin:2px 5px 2px 0;font-size:12px;color:var(--accent2)}
.s-watch{background:var(--watch-bg);border-left:3px solid var(--watch-border);padding:6px 10px;margin:5px 0}
.s-notes{background:var(--surface);border-left:3px solid var(--line2);padding:6px 10px;margin:5px 0;white-space:pre-wrap;font-size:13px}
.guide{background:var(--guide-bg);border-left:3px solid var(--guide-border);color:var(--guide-fg);padding:6px 10px;margin:5px 0;white-space:pre-wrap;font-size:12.5px}
.empty{color:var(--muted);font-size:13px}
.btn.active{background:var(--accent);border-color:var(--accent);color:var(--on-accent)}
.pager{display:none;align-items:center;gap:12px;margin:12px 0 14px;background:var(--card);border:1px solid var(--line2);border-radius:8px;padding:8px 12px}
body.single .pager{display:flex}
.pager .nav{font-size:24px;line-height:1;border:1px solid var(--line2);background:var(--nav);color:var(--ink);border-radius:6px;width:40px;height:38px;cursor:pointer;flex:0 0 auto}
.pager .nav:disabled{opacity:.35;cursor:not-allowed}
.pager .counter{font:700 14px var(--font);color:var(--accent2);min-width:64px;text-align:center;white-space:nowrap}
.pager .ptitle{flex:1;font-size:14px;font-weight:600;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.pager .hint{font-size:11.5px;color:var(--muted);white-space:nowrap}
body.single #pages .page{display:none}
body.single #pages .page.current{display:block;margin-bottom:0}
body.single #pages .page .page-head .chev{display:none}
body.single #pages .page .page-head{cursor:default}
body.single #pages .page.collapsed .page-body{display:block}
details>summary{cursor:pointer;font-size:12.5px;color:var(--accent2)}details>pre{white-space:pre-wrap;font:12px/1.5 var(--font);color:var(--muted)}
footer{margin-top:26px;font-size:11.5px;color:var(--muted);text-align:center}
@media print{.toolbar,.btn,.pill,.pager{display:none!important}.page.collapsed .page-body,.overview.collapsed .ov-body{display:block!important}body.single #pages .page{display:block!important}.page{page-break-inside:avoid;border:none;box-shadow:none}}
</style></head><body><div class="wrap">
<header><h1 id="t"></h1><div class="sub" id="sub"></div><div class="badge" id="badge"></div></header>
<div class="toolbar">
  <button class="btn" id="modeSingle">单页模式（← → 翻页）</button>
  <button class="btn" id="modeAll">全部展开</button>
  <button class="btn" id="collapseAll">全部收起</button>
  <button class="btn primary" id="printBtn">打印 / 存 PDF</button>
</div>
<div class="pager">
  <button class="nav" id="prevBtn" aria-label="上一页">‹</button>
  <span class="counter" id="counter">– / –</span>
  <button class="nav" id="nextBtn" aria-label="下一页">›</button>
  <span class="ptitle" id="ptitle"></span>
  <span class="hint">← → 翻页</span>
</div>
<div class="overview collapsed" id="ov"><h2 id="ovToggle">课程总览 · 点击展开</h2><div class="ov-body" id="ovBody"></div></div>
<div id="pages"></div>
<footer id="footer"></footer></div>
<script id="DATA" type="application/json">${json}</script>
<script>
const D=JSON.parse(document.getElementById('DATA').textContent);
const $=(id)=>document.getElementById(id);
const esc=(s)=>String(s==null?'':s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
$('t').textContent=D.title||'Teaching Notes';
$('sub').textContent=D.sub||'';
$('badge').textContent=(D.student?'学生 '+D.student+' · ':'')+(D.duration?D.duration+' min · ':'')+D.slideCount+' 页 · 纯文字版（无课件图片）';
$('footer').textContent='Standalone text notes · sessionSn '+D.sessionSn+' · 自包含，无需联网或 DSH';
(function(){let h='';if(D.overview)h+='<p>'+esc(D.overview)+'</p>';
 if(D.objectives&&D.objectives.length)h+='<p><b>Objectives</b></p><ul>'+D.objectives.map(o=>'<li>'+esc(o)+'</li>').join('')+'</ul>';
 if(D.audioTracks&&D.audioTracks.length)h+='<p><b>Audio tracks</b></p><ul>'+D.audioTracks.map(t=>'<li>P'+esc(t.page)+' · '+esc(t.track)+' — '+esc(t.purpose)+'</li>').join('')+'</ul>';
 if(D.studentMd)h+='<details><summary>Student profile</summary><pre>'+esc(D.studentMd)+'</pre></details>';
 $('ovBody').innerHTML=h||'<div class="empty">（无总览信息）</div>';})();
function pageHtml(p,n){if(!p)return '<div class="empty">这一页还没有讲稿。</div>';
 let h='';const m=[(p.t0!=null?p.t0+'–'+p.t1+' min':''),(p.talk!=null?'学生说 ~'+p.talk+' min':''),p.role||''].filter(Boolean).join(' · ');
 if(m)h+='<div class="meta" style="margin-bottom:6px">'+esc(m)+'</div>';
 if(p.say&&p.say.length){h+='<div class="s-sec">Say</div>';for(const l of p.say)h+='<div class="s-say">'+l+'</div>';}
 if(p.ask&&p.ask.length){h+='<div class="s-sec">Ask — invite the student to speak</div>';for(const a of p.ask)h+='<div class="s-ask"><b>'+(a.q||'')+'</b>'+(a.wait?'<span>↳ '+esc(a.wait)+'</span>':'')+'</div>';}
 if(p.cn)h+='<div class="s-sec">中文提示</div><div class="s-cn">'+p.cn+'</div>';
 if(p.ipa&&p.ipa.length){h+='<div class="s-sec">Boardwords / IPA</div><div>';for(const [w,ipa] of p.ipa)h+='<span class="ipa-chip">'+esc(w)+' '+esc(ipa)+'</span>';h+='</div>';}
 if(p.watch)h+='<div class="s-sec">Watch / correct</div><div class="s-watch">'+p.watch+'</div>';
 if(p.notes)h+='<div class="s-sec">Script notes</div><div class="s-notes">'+esc(p.notes)+'</div>';
 const g=(D.guides&&D.guides[n-1])||'';
 if(g)h+='<div class="s-sec">TutorABC teaching guides</div><div class="guide">'+esc(g)+'</div>';
 return h;}
const box=$('pages');
D.pages.forEach((p,i)=>{const n=i+1;const d=document.createElement('div');d.className='page';d.id='pg'+n;
 d.innerHTML='<div class="page-head"><span class="num">P'+n+'</span><span class="ttl">'+esc(p?(p.title||p.short||''):'')+'</span><span class="meta">'+esc(p&&p.role?p.role:'')+'</span><span class="chev">▾</span></div><div class="page-body">'+pageHtml(p,n)+'</div>';
 d.querySelector('.page-head').addEventListener('click',()=>d.classList.toggle('collapsed'));box.appendChild(d);});
$('ovToggle').addEventListener('click',()=>$('ov').classList.toggle('collapsed'));
$('printBtn').addEventListener('click',()=>window.print());

// 模式：single（默认，← → 翻页，一次只显示一页）/ all（全部展开）
let idx=0, mode='single';
const pageEls=()=>[...document.querySelectorAll('.page')];
function setMode(m){
  mode=m;
  document.body.classList.toggle('single', m==='single');
  $('modeSingle').classList.toggle('active', m==='single');
  $('modeAll').classList.toggle('active', m==='all');
  pageEls().forEach(x=>x.classList.toggle('collapsed', m==='single'));
  if(m==='single') show(idx);
  else window.scrollTo({top:0,behavior:'smooth'});
}
function show(i){
  idx=Math.max(0,Math.min(D.pages.length-1,i));
  pageEls().forEach((x,k)=>x.classList.toggle('current',k===idx));
  const p=D.pages[idx];
  $('counter').textContent=(idx+1)+' / '+D.pages.length;
  $('ptitle').textContent=p?(p.title||p.short||''):'';
  $('prevBtn').disabled=idx===0;
  $('nextBtn').disabled=idx===D.pages.length-1;
  window.scrollTo({top:0,behavior:'smooth'});
}
$('modeSingle').addEventListener('click',()=>setMode('single'));
$('modeAll').addEventListener('click',()=>setMode('all'));
$('collapseAll').addEventListener('click',()=>{setMode('all');pageEls().forEach(x=>x.classList.add('collapsed'))});
$('prevBtn').addEventListener('click',()=>show(idx-1));
$('nextBtn').addEventListener('click',()=>show(idx+1));
document.addEventListener('keydown',(e)=>{
  const tag=(e.target&&e.target.tagName||'').toLowerCase();
  if(tag==='input'||tag==='textarea'||tag==='select'||e.metaKey||e.ctrlKey||e.altKey) return;
  if(e.key==='ArrowLeft'){e.preventDefault(); if(mode==='single') show(idx-1); else window.scrollBy({top:-window.innerHeight*0.8,behavior:'smooth'});}
  else if(e.key==='ArrowRight'){e.preventDefault(); if(mode==='single') show(idx+1); else window.scrollBy({top:window.innerHeight*0.8,behavior:'smooth'});}
  else if(e.key==='Home'){e.preventDefault(); show(0);}
  else if(e.key==='End'){e.preventDefault(); show(D.pages.length-1);}
});
setMode('single');
</script></body></html>`
}

const mdOut = join(outDir, 'teaching-notes.md')
const htmlOut = join(outDir, 'teaching-notes-text.html')
writeFileSync(mdOut, md(), 'utf8')
writeFileSync(htmlOut, html(), 'utf8')
console.log('WROTE', mdOut, '(' + (readFileSync(mdOut).length / 1024).toFixed(1) + ' KB)')
console.log('WROTE', htmlOut, '(' + (readFileSync(htmlOut).length / 1024).toFixed(1) + ' KB)')
