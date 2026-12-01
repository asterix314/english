/* ==========================================================
   Lesson script app
   - Present mode: one slide at a time, keyboard driven
   - Scroll mode: everything in one column, for prep/print
   ========================================================== */
(function () {
  "use strict";

  var S = LESSON.slides;
  var cur = 0;
  var mode = "deck";

  /* ---------- helpers ---------- */
  function el(tag, cls, html) {
    var n = document.createElement(tag);
    if (cls) n.className = cls;
    if (html != null) n.innerHTML = html;
    return n;
  }
  function pad(n) { return (n < 10 ? "0" : "") + n; }
  function hasSlide(n) { return n >= 1 && n <= 11; }
  function imgSrc(n) { return "assets/slide-" + pad(n) + ".jpg"; }
  function mmss(sec) { var m = Math.floor(sec / 60), s = sec % 60; return pad(m) + ":" + pad(s); }

  /* ---------- IPA copy (delegated, works in both modes) ---------- */
  (function () {
    var toast = document.getElementById("toast"), tid;
    function note(msg) {
      toast.textContent = msg || "Copied";
      toast.classList.add("on");
      clearTimeout(tid);
      tid = setTimeout(function () { toast.classList.remove("on"); }, 1400);
    }
    document.addEventListener("click", function (e) {
      var chip = e.target.closest(".chip");
      if (!chip) return;
      var val = chip.getAttribute("data-copy") || "";
      function ok(btn) {
        btn.classList.add("copied");
        setTimeout(function () { btn.classList.remove("copied"); }, 900);
        note("Copied  " + val);
      }
      function fallback(btn) {
        var ta = document.createElement("textarea");
        ta.value = val;
        ta.style.cssText = "position:fixed;opacity:0";
        document.body.appendChild(ta);
        ta.select();
        try { document.execCommand("copy"); ok(btn); }
        catch (err) { note("Copy blocked — select it manually"); }
        document.body.removeChild(ta);
      }
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(val).then(function () { ok(chip); },
          function () { fallback(chip); });
      } else fallback(chip);
    });
  })();

  /* ---------- lightbox ---------- */
  (function () {
    var lb = document.getElementById("lb"), im = document.getElementById("lbimg");
    document.addEventListener("click", function (e) {
      var th = e.target.closest("[data-full]");
      if (th) { im.src = th.getAttribute("data-full"); lb.classList.add("on"); }
      else if (e.target === lb || e.target === im) lb.classList.remove("on");
    });
    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape") lb.classList.remove("on");
    });
  })();

  /* ---------- build the body of one slide card ---------- */
  function buildBody(s) {
    var frag = document.createDocumentFragment();

    // -- talk target bar
    var share = Math.round((s.talk / (s.t1 - s.t0 || 1)) * 100);
    var tb = el("div", "talkbar");
    tb.innerHTML =
      '<span>She talks ≈ <b>' + share + '%</b> of these ' + Math.round((s.t1 - s.t0) * 10) / 10 +
      ' min</span><span class="track"><i style="width:' + share + '%"></i><u style="left:60%"></u></span>';
    frag.appendChild(tb);

    // -- YOU SAY
    if (s.say && s.say.length) {
      frag.appendChild(el("div", "lbl lbl-say", "You say"));
      var sy = el("div", "say");
      s.say.forEach(function (p) { sy.appendChild(el("p", null, p)); });
      frag.appendChild(sy);
    }

    // -- SHE TALKS
    if (s.ask && s.ask.length) {
      var b = el("div", "block");
      b.appendChild(el("div", "lbl lbl-ask", "Ask her — then wait"));
      var box = el("div", "ask");
      s.ask.forEach(function (a, i) {
        var it = el("div", "item");
        it.innerHTML =
          '<span class="num">' + (i + 1) + '</span>' +
          '<div class="q">' + a.q + '</div>' +
          (a.wait ? '<span class="wait">' + a.wait + '</span>' : "");
        box.appendChild(it);
      });
      b.appendChild(box);
      frag.appendChild(b);
    }

    // -- Chinese support
    if (s.cn) {
      frag.appendChild(el("div", "lbl lbl-cn", "用中文说她更省时间"));
      frag.appendChild(el("div", "cn", s.cn));
    }

    // -- IPA
    if (s.ipa && s.ipa.length) {
      var iw = el("div", "block");
      iw.appendChild(el("div", "lbl lbl-ipa", "IPA — click to copy"));
      var chips = el("div", "chips");
      s.ipa.forEach(function (pair) {
        var c = el("button", "chip");
        c.setAttribute("data-copy", pair[1]);
        c.innerHTML = '<span class="w">' + pair[0] + '</span><span class="p">' + pair[1] + "</span>";
        chips.appendChild(c);
      });
      iw.appendChild(chips);
      frag.appendChild(iw);
    }

    // -- word pair comparison
    if (s.pair) {
      var pw = el("div", "block");
      pw.appendChild(el("div", "lbl lbl-pair", "Look-alike words — don’t mix these"));
      var pg = el("div", "pairgrid");
      [s.pair.a, s.pair.b].forEach(function (w, idx) {
        var c = el("div", "paircard " + (idx === 0 ? "good" : "other"));
        c.innerHTML =
          '<div class="pw">' + w.w + '</div>' +
          '<button class="chip" data-copy="' + w.ipa + '"><span class="p">' + w.ipa + '</span></button>' +
          '<div class="pcn"><b>' + w.cn + '</b></div>' +
          '<div class="pgl">' + w.gloss + '</div>';
        pg.appendChild(c);
      });
      pw.appendChild(pg);
      if (s.pair.tip) pw.appendChild(el("div", "pairtip", s.pair.tip));
      frag.appendChild(pw);
    }

    // -- original teacher notes, verbatim
    if (s.notes) {
      var nb = el("div", "block");
      nb.appendChild(el("div", "lbl lbl-notes", "Original teacher notes"));
      nb.appendChild(el("div", "notes", s.notes));
      frag.appendChild(nb);
    }

    // -- watch
    if (s.watch) {
      frag.appendChild(el("div", "lbl lbl-watch", "Listen for"));
      frag.appendChild(el("div", "watch", s.watch));
    }

    return frag;
  }

  /* ---------- present mode ---------- */
  var panel = document.getElementById("panel");
  var pos = document.getElementById("pos");
  var progFill = document.getElementById("progFill");
  var prevBtn = document.getElementById("prevBtn");
  var nextBtn = document.getElementById("nextBtn");
  var jump = document.getElementById("jump");

  // jump selector
  S.forEach(function (s, i) {
    var o = el("option");
    o.value = i;
    o.textContent = pad(s.n) + " · " + s.short + "  (" + mmss(s.t0 * 60) + ")";
    jump.appendChild(o);
  });

  function renderDeck(i) {
    cur = Math.max(0, Math.min(S.length - 1, i));
    var s = S[cur];
    panel.innerHTML = "";
    var col = el("div", "pcol");
    col.appendChild(buildBodyTop(s));
    col.appendChild(buildBody(s));
    panel.appendChild(col);
    document.title = "S" + s.n + " · " + s.title + " — Lesson Script";
    pos.textContent = (cur + 1) + " / " + S.length;
    progFill.style.width = ((cur + 1) / S.length * 100) + "%";
    prevBtn.disabled = cur === 0;
    nextBtn.disabled = cur === S.length - 1;
    jump.value = cur;
    panel.scrollTop = 0;
    countTalk(cur);
  }

  function buildBodyTop(s) {
    var head = el("div", "shead");

    // small eyeball thumbnail of the real slide
    var th = el("div", "eyeball");
    if (hasSlide(s.n)) {
      th.setAttribute("data-full", imgSrc(s.n));
      th.innerHTML = '<img src="' + imgSrc(s.n) + '" alt="Slide ' + s.n + ' preview">';
    } else {
      th.className += " none";
      th.innerHTML = '<span>spoken<br>opener</span>';
    }
    head.appendChild(th);

    var txt = el("div", "shead-txt");
    var r1 = el("div", "row1");
    r1.appendChild(el("span", "badge", "SLIDE " + s.n));
    r1.appendChild(el("span", "role " + s.role, s.role));
    r1.appendChild(el("span", "clock", mmss(s.t0 * 60) + " – " + mmss(s.t1 * 60)));
    txt.appendChild(r1);
    txt.appendChild(el("h1", null, s.title));
    head.appendChild(txt);
    return head;
  }

  /* cumulative "her time" meter */
  var talkPct = document.getElementById("talkPct");
  var talkFill = document.getElementById("talkFill");
  function countTalk(upto) {
    var herMin = 0, totalMin = 0;
    for (var i = 0; i <= upto; i++) {
      herMin += S[i].talk || 0;
      totalMin += (S[i].t1 - S[i].t0) || 0;
    }
    var pct = totalMin ? Math.round((herMin / totalMin) * 100) : 0;
    talkPct.textContent = pct + "%";
    talkFill.style.width = pct + "%";
    talkFill.style.background = pct >= 55
      ? "linear-gradient(90deg,#34a06f,#0d7a52)"
      : "linear-gradient(90deg,#f0b429,#c98a10)";
  }

  function go(d) { renderDeck(cur + d); }

  prevBtn.addEventListener("click", function () { go(-1); });
  nextBtn.addEventListener("click", function () { go(1); });
  jump.addEventListener("change", function () { renderDeck(+jump.value); });

  document.addEventListener("keydown", function (e) {
    if (mode !== "deck") return;
    if (e.target.matches("select, input, textarea")) return;
    if (e.key === "ArrowRight" || e.key === "PageDown" || e.key === " ") { e.preventDefault(); go(1); }
    if (e.key === "ArrowLeft" || e.key === "PageUp") { e.preventDefault(); go(-1); }
    if (e.key === "f" || e.key === "F") { toggleFS(); }
    if (e.key === "b" || e.key === "B") { document.body.classList.toggle("bigtext"); }
    if (e.key === "Home") { e.preventDefault(); renderDeck(0); }
    if (e.key === "End") { e.preventDefault(); renderDeck(S.length - 1); }
  });

  /* ---------- scroll mode ---------- */
  var scrollWrap = document.getElementById("scards");
  var srail = document.getElementById("srail");
  var built = false;

  function buildScroll() {
    if (built) return;
    built = true;

    var intro = el("section", "intropanel");
    intro.innerHTML =
      '<h2>Before you start</h2>' +
      '<div class="m">Deck slide 1 = material page 2 (page 1 is her profile sheet). Times are cumulative clock times, 0:00 → 45:00.</div>' +
      '<div class="mini"><h3>Who you’re teaching</h3>' +
      '<p><b>明甜 / Ming Tian</b> · 31–35 · China · Level 4 (CEFR A2 — matches the deck).</p>' +
      '<p>90 sessions total, but only <b>1 with you</b> (13 Oct). Treat her as new.</p>' +
      '<p><span class="pill">Potential renewal</span><span class="pill">Follower</span></p></div>' +
      '<div class="mini"><h3>Her preferences</h3>' +
      '<p>Wants encouragement · extra vocabulary · pronunciation <b>and</b> grammar corrected more often · to be pushed into <b>full sentences</b>.</p>' +
      '<p>Focus tag: <b>Grammar</b>.</p></div>' +
      '<div class="mini"><h3>Balance rule</h3>' +
      '<p>The script is deliberately short so she does the talking. Aim for her speaking ≈ 60% of the lesson. When in doubt: ask, then <b>wait</b>.</p>' +
      '<p><b>Behind schedule?</b> Cut slide 8 (Discussion) or slide 6 (Review) — 3–4 min back.</p></div>';
    scrollWrap.appendChild(intro);

    S.forEach(function (s) {
      var card = el("section", "card");
      card.id = "sc" + s.n;
      var inner = el("div", "inner");
      var left = el("div");
      left.appendChild(buildBodyTop(s));
      left.appendChild(buildBody(s));
      inner.appendChild(left);

      var th = el("div", "thumb");
      th.setAttribute("data-full", imgSrc(s.n));
      th.innerHTML = '<img src="' + imgSrc(s.n) + '" alt="Slide ' + s.n + '" >';
      inner.appendChild(th);

      card.appendChild(inner);
      scrollWrap.appendChild(card);

      var a = el("a");
      a.href = "#sc" + s.n;
      a.innerHTML = '<span class="n">' + pad(s.n) + '</span><span>' + s.short +
        '</span><span class="m">' + mmss(s.t0 * 60) + '</span>';
      srail.appendChild(a);
    });

    // rail highlight
    if ("IntersectionObserver" in window) {
      var io = new IntersectionObserver(function (es) {
        es.forEach(function (en) {
          if (!en.isIntersecting) return;
          [].forEach.call(srail.children, function (a) {
            a.classList.toggle("on", a.getAttribute("href") === "#" + en.target.id);
          });
        });
      }, { rootMargin: "-12% 0px -72% 0px" });
      [].forEach.call(scrollWrap.querySelectorAll(".card"), function (c) { io.observe(c); });
    }
  }

  /* ---------- mode switch ---------- */
  var deckEl = document.getElementById("deck");
  var scrollEl = document.getElementById("scroll");
  var dnav = document.getElementById("dnav");
  var bDeck = document.getElementById("modeDeck");
  var bScroll = document.getElementById("modeScroll");

  function setMode(m) {
    mode = m;
    var isDeck = m === "deck";
    deckEl.hidden = !isDeck;
    scrollEl.hidden = isDeck;
    dnav.hidden = !isDeck;
    bDeck.classList.toggle("on", isDeck);
    bScroll.classList.toggle("on", !isDeck);
    if (!isDeck) {
      buildScroll();
      scrollEl.scrollTop = 0;
      document.title = "All slides — Lesson Script";
    } else {
      renderDeck(cur);
    }
    try { localStorage.setItem("wf-mode", m); } catch (e) {}
  }
  bDeck.addEventListener("click", function () { setMode("deck"); });
  bScroll.addEventListener("click", function () { setMode("scroll"); });

  /* ---------- timer ---------- */
  (function () {
    var total = LESSON.meta.duration * 60, left = total, running = false, iv = null;
    var clk = document.getElementById("clk"), box = document.getElementById("tm");
    var startBtn = document.getElementById("startBtn"), resetBtn = document.getElementById("resetBtn");
    function paint() {
      clk.textContent = mmss(left);
      box.classList.toggle("warn", left <= 600 && left > 180);
      box.classList.toggle("crit", left <= 180);
      document.title = clk.textContent + " · " + (S[cur] ? "S" + S[cur].n + " " + S[cur].short : "");
    }
    function tick() { if (left > 0) { left--; paint(); } else { stop(); } }
    function stop() { running = false; clearInterval(iv); startBtn.textContent = "Start"; }
    startBtn.addEventListener("click", function () {
      if (running) stop();
      else { running = true; startBtn.textContent = "Pause"; iv = setInterval(tick, 1000); }
    });
    resetBtn.addEventListener("click", function () { stop(); left = total; paint(); });
    paint();
  })();

  /* ---------- fullscreen ---------- */
  document.getElementById("fsBtn").addEventListener("click", toggleFS);
  function toggleFS() {
    if (!document.fullscreenElement) {
      (document.documentElement.requestFullscreen || function () {}).call(document.documentElement);
    } else if (document.exitFullscreen) document.exitFullscreen();
  }

  /* ---------- print: make sure the full document is built first ---------- */
  document.getElementById("printBtn").addEventListener("click", function () {
    buildScroll();  // build the full document without leaving Present mode
    // let the DOM settle so lazy images get a chance to load
    setTimeout(function () { window.print(); }, 120);
  });
  window.addEventListener("beforeprint", function () { buildScroll(); });

  /* ---------- boot ---------- */
  var saved = null;
  try { saved = localStorage.getItem("wf-mode"); } catch (e) {}
  renderDeck(0);
  setMode(saved === "scroll" ? "scroll" : "deck");
})();
