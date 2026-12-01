// 把一节课的备课资料导出成「单文件、自包含」HTML：
//   - 幻灯片图片全部内联成 base64 data URI
//   - 讲稿 script.json、学生档案、教学备注全部内联
//   - 无外部依赖、无 fetch、无服务端 —— 直接 file:// 双击打开即可
// 用法：node build-standalone.mjs <sessionSn> [输出路径]
import { readFileSync, writeFileSync, existsSync } from 'node:fs'
import { join } from 'node:path'
import { fileURLToPath } from 'node:url'

const ROOT = fileURLToPath(new URL('.', import.meta.url))
const DATA = join(ROOT, 'web', 'data')
const sn = String(process.argv[2] || '').replace(/[^0-9A-Za-z_-]/g, '')
if (!sn) { console.error('用法: node build-standalone.mjs <sessionSn> [out.html]'); process.exit(1) }
const dir = join(DATA, sn)
if (!existsSync(dir)) { console.error('找不到课程目录:', dir); process.exit(1) }

const meta = JSON.parse(readFileSync(join(dir, 'meta.json'), 'utf8'))
const script = existsSync(join(dir, 'script.json')) ? JSON.parse(readFileSync(join(dir, 'script.json'), 'utf8')) : null
const studentMd = existsSync(join(dir, 'student.md')) ? readFileSync(join(dir, 'student.md'), 'utf8') : ''
const notesMd = existsSync(join(dir, 'notes.md')) ? readFileSync(join(dir, 'notes.md'), 'utf8') : ''
const slideCount = Number(meta.slideCount) || (meta.slides ? meta.slides.length : 0)

// 幻灯片 → base64 data URI
const slides = []
for (let i = 1; i <= slideCount; i++) {
  const f = join(dir, `slide-${String(i).padStart(2, '0')}.jpg`)
  if (!existsSync(f)) { slides.push(''); continue }
  slides.push('data:image/jpeg;base64,' + readFileSync(f).toString('base64'))
}

// 音频（若有）→ base64 data URI
const audioByPage = {}
for (const a of (meta.audio || [])) {
  const f = join(dir, String(a.file || a.path || '').split('/').pop())
  if (existsSync(f)) audioByPage[String(a.page)] = 'data:audio/mpeg;base64,' + readFileSync(f).toString('base64')
}

const payload = {
  title: meta.title || '',
  sub: meta.sub || meta.description || '',
  student: meta.client ? meta.client.name : '',
  sessionSn: sn,
  duration: Number(meta.duration) || 45,
  overview: script?.meta?.overview || '',
  objectives: script?.meta?.objectives || [],
  audioTracks: script?.meta?.audioTracks || [],
  pages: script?.pages || [],
  slides,
  audioByPage,
  studentMd,
  notesMd,
  slideCount,
}

// ---------- HTML 模板 ----------
const html = `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>${esc(payload.title)} — Teaching Notes</title>
<style>
:root{color-scheme:light dark;
  --ink:#1a1a1a;--muted:#666;--line:#b8b8b8;--line2:#dcdcdc;--bg:#f5f5f5;--card:#fff;
  --accent:#1565c0;--accent2:#0d47a1;--ok:#2e7d32;--on-accent:#fff;
  --surface-alt:#fafafa;--chip-bg:#eef4fb;--chip-border:#cfe0f2;
  --say-border:#b9cdf0;--ask-bg:#eef6ee;--ask-border:#6aa36a;--ask-fg:#2e6b2e;
  --cn-bg:#fff8e6;--cn-border:#e0b040;--watch-bg:#fdeeee;--watch-border:#d06060;
  --guide-bg:#f4f6f8;--guide-fg:#444;--guide-border:#8a8a8a;
  --shadow:0 1px 3px rgba(0,0,0,.08);--stage:#eee;--nav:#fff;--hover:#f0f0f0;
  --font:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"PingFang SC","Microsoft YaHei",sans-serif;
}
@media (prefers-color-scheme:dark){:root{
  --ink:#e6e6e6;--muted:#9aa0a6;--line:#4a4a4a;--line2:#383838;--bg:#161616;--card:#212121;
  --accent:#6ea8fe;--accent2:#8cbcff;--ok:#66bb6a;--on-accent:#101418;
  --surface-alt:#262626;--chip-bg:#1e2c3d;--chip-border:#31465f;
  --say-border:#3d5678;--ask-bg:#1e3323;--ask-border:#5f9665;--ask-fg:#a5d6a5;
  --cn-bg:#3a3320;--cn-border:#b8963f;--watch-bg:#3a2222;--watch-border:#b55c5c;
  --guide-bg:#262626;--guide-fg:#bdbdbd;--guide-border:#6a6a6a;
  --shadow:0 1px 3px rgba(0,0,0,.5);--stage:#1a1a1a;--nav:#2a2a2a;--hover:#363636;
}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:14px/1.6 var(--font)}
.wrap{max-width:1180px;margin:0 auto;padding:18px 20px 60px}
header{display:flex;flex-wrap:wrap;align-items:baseline;gap:10px;border-bottom:2px solid var(--accent);padding-bottom:10px;margin-bottom:16px}
header h1{margin:0;font-size:20px;color:var(--accent2)}
header .sub{color:var(--muted);font-size:13px;flex:1 1 100%;order:3}
header .badge{font-size:12px;color:var(--muted);white-space:nowrap}
.top-actions{margin-left:auto;display:flex;gap:8px}
.btn{font:600 12.5px var(--font);border:1px solid var(--line);background:var(--nav);color:var(--ink);padding:5px 12px;border-radius:6px;cursor:pointer}
.btn:hover{background:var(--hover)}
.btn.primary{background:var(--accent);border-color:var(--accent);color:var(--on-accent)}
.meta-card{background:var(--card);border:1px solid var(--line2);border-radius:8px;padding:12px 16px;margin-bottom:16px}
.meta-card.collapsed .meta-body{display:none}
.meta-card h2{margin:0;font-size:14px;color:var(--accent2);cursor:pointer}
.meta-body p{margin:8px 0;font-size:13px}
.meta-body ul{margin:6px 0;padding-left:22px;font-size:13px}
.meta-body pre{white-space:pre-wrap;font:12px/1.5 var(--font);color:var(--muted);margin:6px 0}
.stage{display:flex;gap:12px;align-items:stretch}
.gallery{flex:1 1 56%;min-width:0;background:var(--card);border:1px solid var(--line2);border-radius:8px;padding:10px;display:flex;flex-direction:column}
.gallery-top{display:flex;align-items:center;gap:10px;margin-bottom:8px}
.gallery-top .counter{font:600 13px var(--font);color:var(--accent2)}
.nav{font-size:26px;line-height:1;border:1px solid var(--line2);background:var(--nav);color:var(--ink);border-radius:6px;width:38px;height:38px;cursor:pointer}
.nav:disabled{opacity:.35;cursor:not-allowed}
.imgbox{background:var(--stage);border-radius:6px;flex:1;min-height:280px;display:flex;align-items:center;justify-content:center;overflow:hidden}
.imgbox img{max-width:100%;max-height:64vh;width:auto;height:auto;display:block;box-shadow:var(--shadow)}
.thumbs{display:flex;gap:6px;padding:8px 0 0;overflow-x:auto}
.thumbs img{width:64px;height:48px;object-fit:cover;border:2px solid transparent;border-radius:4px;cursor:pointer;flex:0 0 auto}
.thumbs img.active{border-color:var(--accent)}
.audiobar{margin-top:8px}
.audiobar audio{width:100%}
.script{flex:1 1 42%;min-width:0;background:var(--card);border:1px solid var(--line2);border-radius:8px;padding:14px 16px;max-height:78vh;overflow-y:auto}
.script h4{margin:0 0 4px;font-size:14px;color:var(--accent2)}
.script-meta{font-size:11.5px;color:var(--muted);margin-bottom:8px}
.s-sec{margin:12px 0 3px;font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;color:var(--accent2)}
.s-say{margin:3px 0;padding-left:10px;border-left:3px solid var(--say-border)}
.s-ask{background:var(--ask-bg);border-left:3px solid var(--ask-border);border-radius:3px;padding:6px 10px;margin:5px 0}
.s-ask b{display:block;color:var(--ask-fg)}
.s-ask span{font-size:11.5px;color:var(--muted)}
.s-cn{background:var(--cn-bg);border-left:3px solid var(--cn-border);padding:6px 10px;margin:5px 0}
.ipa-chip{display:inline-block;background:var(--chip-bg);border:1px solid var(--chip-border);border-radius:12px;padding:1px 9px;margin:2px 5px 2px 0;font-size:11.5px;color:var(--accent2)}
.s-watch{background:var(--watch-bg);border-left:3px solid var(--watch-border);padding:6px 10px;margin:5px 0}
.s-notes{background:var(--surface-alt);border-left:3px solid var(--line);padding:6px 10px;margin:5px 0;white-space:pre-wrap}
.guide{background:var(--guide-bg);border-left:3px solid var(--guide-border);color:var(--guide-fg);padding:6px 10px;margin:5px 0;white-space:pre-wrap;font-size:12px}
.empty{color:var(--muted);font-size:12.5px;padding:10px 0}
footer{margin-top:22px;font-size:11.5px;color:var(--muted);text-align:center}
@media print{
  .top-actions,.nav,.thumbs{display:none!important}
  .stage{display:block}
  .gallery,.script{max-height:none;border:none;box-shadow:none;page-break-inside:avoid}
  .imgbox{min-height:0}
}
@media (max-width:820px){.stage{flex-direction:column}.script{max-height:none}}
</style>
</head>
<body>
<div class="wrap">
<header>
  <h1 id="title"></h1>
  <span class="badge" id="badges"></span>
  <span class="sub" id="sub"></span>
  <span class="top-actions">
    <button class="btn" id="overviewBtn">课程总览</button>
    <button class="btn primary" id="printBtn">打印 / 存 PDF</button>
  </span>
</header>

<div class="meta-card collapsed" id="metaCard">
  <h2 id="metaToggle">课程总览 · 点击展开 / 收起</h2>
  <div class="meta-body" id="metaBody"></div>
</div>

<div class="stage">
  <div class="gallery">
    <div class="gallery-top">
      <button class="nav" id="prevBtn" aria-label="上一页">‹</button>
      <span class="counter" id="counter">– / –</span>
      <button class="nav" id="nextBtn" aria-label="下一页">›</button>
      <span class="badge" id="pageLabel"></span>
    </div>
    <div class="imgbox"><img id="slideImg" alt="课件幻灯片"></div>
    <div class="thumbs" id="thumbs"></div>
    <div class="audiobar" id="audioBar" hidden><audio id="audioPlayer" controls preload="none"></audio></div>
  </div>
  <div class="script" id="scriptBody"></div>
</div>
<footer id="footer"></footer>
</div>

<script id="DATA" type="application/json">__DATA_JSON__</script>
<script>
const D = JSON.parse(document.getElementById('DATA').textContent);
let idx = 0;
const $ = (id) => document.getElementById(id);
const esc = (s) => String(s==null?'':s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

$('title').textContent = D.title || 'Teaching Notes';
$('badges').textContent = (D.student?('学生 '+D.student+' · '):'') + (D.duration? D.duration+' min · ':'') + D.slideCount + ' slides';
$('sub').textContent = D.sub || '';
$('footer').textContent = 'Standalone teaching notes · sessionSn ' + D.sessionSn + ' · 全部内容与图片已内嵌，无需联网或 DSH';

// 总览
(function(){
  const b = $('metaBody');
  let h = '';
  if (D.overview) h += '<p>' + esc(D.overview) + '</p>';
  if (D.objectives && D.objectives.length) h += '<p><b>Objectives</b></p><ul>' + D.objectives.map(o=>'<li>'+esc(o)+'</li>').join('') + '</ul>';
  if (D.audioTracks && D.audioTracks.length) h += '<p><b>Audio tracks</b></p><ul>' + D.audioTracks.map(t=>'<li>P'+esc(t.page)+' · '+esc(t.track)+' — '+esc(t.purpose)+'</li>').join('') + '</ul>';
  if (D.studentMd) h += '<p><b>Student profile</b></p><pre>' + esc(D.studentMd) + '</pre>';
  if (D.notesMd) h += '<p><b>Teacher notes</b></p><pre>' + esc(D.notesMd) + '</pre>';
  if (!h) h = '<div class="empty">（无总览信息）</div>';
  b.innerHTML = h;
})();
$('metaToggle').addEventListener('click',()=>$('metaCard').classList.toggle('collapsed'));
$('overviewBtn').addEventListener('click',()=>{$('metaCard').classList.remove('collapsed'); $('metaCard').scrollIntoView({behavior:'smooth',block:'start'})});
$('printBtn').addEventListener('click',()=>window.print());

// 缩略图
const thumbs = $('thumbs');
D.slides.forEach((src,i)=>{
  const im = document.createElement('img');
  im.src = src; im.alt = 'P'+(i+1); im.dataset.i = i;
  im.addEventListener('click',()=>show(i));
  thumbs.appendChild(im);
});

function pageFor(n){ return (D.pages||[]).find(p=>Number(p.slide)===n)||null; }

function renderScript(p){
  const box = $('scriptBody');
  if (!p){ box.innerHTML = '<div class="empty">这一页还没有讲稿。</div>'; return; }
  let h = '<h4>'+esc(p.slide)+'. '+esc(p.title||p.short||'')+'</h4>';
  const meta = [ (p.t0!=null? p.t0+'–'+p.t1+' min':''), (p.talk!=null?'学生说 ~'+p.talk+' min':''), p.role||'' ].filter(Boolean).join(' · ');
  if (meta) h += '<div class="script-meta">'+esc(meta)+'</div>';
  if (p.say && p.say.length){ h += '<div class="s-sec">Say</div>'; for(const l of p.say) h += '<div class="s-say">'+l+'</div>'; }
  if (p.ask && p.ask.length){ h += '<div class="s-sec">Ask — invite the student to speak</div>'; for(const a of p.ask) h += '<div class="s-ask"><b>'+(a.q||'')+'</b>'+(a.wait?'<span>↳ '+esc(a.wait)+'</span>':'')+'</div>'; }
  if (p.cn) h += '<div class="s-sec">中文提示</div><div class="s-cn">'+p.cn+'</div>';
  if (p.ipa && p.ipa.length){ h += '<div class="s-sec">Boardwords / IPA</div><div>'; for(const [w,ipa] of p.ipa) h += '<span class="ipa-chip">'+esc(w)+' '+esc(ipa)+'</span>'; h += '</div>'; }
  if (p.watch) h += '<div class="s-sec">Watch / correct</div><div class="s-watch">'+p.watch+'</div>';
  if (p.notes) h += '<div class="s-sec">Script notes</div><div class="s-notes">'+esc(p.notes)+'</div>';
  h += '<div class="s-sec">TutorABC teaching guides</div><div class="guide">'+(D.notesMd && D.notesMd.trim()?esc(D.notesMd):'（这一页没有教学备注）')+'</div>';
  box.innerHTML = h;
}

function show(i){
  idx = Math.max(0, Math.min(D.slides.length-1, i));
  $('slideImg').src = D.slides[idx] || '';
  $('slideImg').alt = '课件第 '+(idx+1)+' 页';
  $('counter').textContent = (idx+1)+' / '+D.slides.length;
  $('pageLabel').textContent = 'P'+(idx+1);
  $('prevBtn').disabled = idx===0;
  $('nextBtn').disabled = idx===D.slides.length-1;
  thumbs.querySelectorAll('img').forEach((t,k)=>t.classList.toggle('active',k===idx));
  const active = thumbs.querySelector('img.active'); if(active) active.scrollIntoView({block:'nearest',inline:'nearest'});
  renderScript(pageFor(idx+1));
  const au = D.audioByPage[String(idx+1)];
  const bar = $('audioBar'), pl = $('audioPlayer');
  if (au){ bar.hidden=false; if(pl.src!==au) pl.src=au; } else { bar.hidden=true; pl.pause(); pl.removeAttribute('src'); }
  $('scriptBody').scrollTop = 0;
}
$('prevBtn').addEventListener('click',()=>show(idx-1));
$('nextBtn').addEventListener('click',()=>show(idx+1));
document.addEventListener('keydown',(e)=>{
  if(e.key==='ArrowLeft'){e.preventDefault();show(idx-1)}
  else if(e.key==='ArrowRight'){e.preventDefault();show(idx+1)}
});
show(0);
</script>
</body>
</html>`

function esc(s) {
  return String(s == null ? '' : s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]))
}

// JSON 内联进 <script type="application/json">：只需防 </script> 提前闭合
const json = JSON.stringify(payload).replace(/<\/script/gi, '<\\/script')
const out = html.replace('__DATA_JSON__', json)

const outPath = process.argv[3]
  ? join(process.cwd(), process.argv[3])
  : join(dir, 'teaching-notes.html')
writeFileSync(outPath, out, 'utf8')
console.log('WROTE', outPath, '(' + (out.length / 1024 / 1024).toFixed(2) + ' MB)')
