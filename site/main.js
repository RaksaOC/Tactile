/* Tactile landing page. Plain JS, no dependencies. */
(() => {
  const $ = (s, r = document) => r.querySelector(s);
  const $$ = (s, r = document) => [...r.querySelectorAll(s)];
  const clamp = (v, a, b) => Math.min(b, Math.max(a, v));
  const reduce = matchMedia("(prefers-reduced-motion: reduce)").matches;

  /* Reveal on scroll */
  const io = new IntersectionObserver((es) => es.forEach((e) => { if (e.isIntersecting) { e.target.classList.add("in"); io.unobserve(e.target); } }), { threshold: 0.15 });
  $$(".reveal").forEach((el) => io.observe(el));
  $$(".feature .f-copy, .tile, .b, .sec-head, .pr-grid article, .dl").forEach((el) => { el.classList.add("reveal"); io.observe(el); });

  /* Clocks */
  const tick = () => {
    const d = new Date();
    const t = d.toLocaleTimeString([], { hour: "numeric", minute: "2-digit" });
    $("#clock").textContent = t;
    $("#mbClock").textContent = d.toLocaleDateString([], { weekday: "short" }) + " " + t;
  };
  tick(); setInterval(tick, 10000);

  /* Little sound kit (WebAudio, only after a user gesture) */
  let ac;
  const audio = () => (ac ||= new (window.AudioContext || window.webkitAudioContext)());
  const blip = (f = 880, d = 0.06, type = "sine", g = 0.05) => {
    try {
      const a = audio(), o = a.createOscillator(), v = a.createGain();
      o.type = type; o.frequency.value = f; v.gain.value = g;
      v.gain.exponentialRampToValueAtTime(0.0001, a.currentTime + d);
      o.connect(v).connect(a.destination); o.start(); o.stop(a.currentTime + d);
    } catch (_) {}
  };
  const thud = () => {
    try {
      const a = audio(), o = a.createOscillator(), v = a.createGain();
      o.frequency.setValueAtTime(160, a.currentTime); o.frequency.exponentialRampToValueAtTime(40, a.currentTime + 0.25);
      v.gain.setValueAtTime(0.4, a.currentTime); v.gain.exponentialRampToValueAtTime(0.001, a.currentTime + 0.3);
      o.connect(v).connect(a.destination); o.start(); o.stop(a.currentTime + 0.32);
    } catch (_) {}
  };

  /* HERO: the control pad you can drive */
  const tp = $("#trackpad"), hud = $("#hud"), cells = $$(".cell"), finger = $("#finger"), cur = $("#hudCursor"), opt = $("#optKey"), toast = $("#toast"), notch = $("#heroNotch");
  let armed = false, auto = true, autoT = 0, lastUser = 0, hot = -1, toastTimer;
  const showToast = (msg) => {
    toast.textContent = msg; toast.classList.add("on"); notch.classList.add("wide");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => { toast.classList.remove("on"); notch.classList.remove("wide"); }, 1400);
  };
  const place = (x, y, touching) => {
    finger.style.left = x * 100 + "%"; finger.style.top = y * 100 + "%";
    finger.classList.toggle("on", touching);
    cur.style.left = 9 + x * (hud.clientWidth - 18) + "px"; cur.style.top = 9 + y * (hud.clientHeight - 18) + "px";
    const i = touching ? clamp(Math.floor(y * 2), 0, 1) * 3 + clamp(Math.floor(x * 3), 0, 2) : -1;
    if (i !== hot) { cells.forEach((c, k) => c.classList.toggle("hot", k === i)); if (i >= 0) blipSoft(); hot = i; }
  };
  let soundOn = false;
  const blipSoft = () => { if (soundOn) blip(1400, 0.025, "triangle", 0.025); };
  const arm = (on) => {
    armed = on; opt.classList.toggle("down", on); tp.classList.toggle("armed", on); hud.classList.toggle("on", on);
    if (!on) { place(0.5, 0.5, false); }
  };
  const tapCell = () => {
    if (hot < 0) return;
    const c = cells[hot]; c.classList.remove("tap"); void c.offsetWidth; c.classList.add("tap");
    showToast(c.dataset.a); if (soundOn) blip(660, 0.08, "sine", 0.06);
  };
  const user = () => { lastUser = performance.now(); if (auto) { auto = false; tp.classList.remove("auto"); arm(false); } };
  addEventListener("keydown", (e) => { if (e.key === "Alt") { user(); soundOn = true; arm(true); e.preventDefault(); } });
  addEventListener("keyup", (e) => { if (e.key === "Alt") arm(false); });
  addEventListener("blur", () => arm(false));
  opt.addEventListener("pointerdown", (e) => { user(); soundOn = true; arm(!armed); e.preventDefault(); });
  tp.addEventListener("pointermove", (e) => {
    if (auto) return;
    const r = tp.getBoundingClientRect();
    const x = clamp((e.clientX - r.left) / r.width, 0, 1), y = clamp((e.clientY - r.top) / r.height, 0, 1);
    lastUser = performance.now();
    if (armed) place(x, y, true);
  });
  tp.addEventListener("pointerdown", (e) => { user(); soundOn = true; if (!armed) { arm(true); } const r = tp.getBoundingClientRect(); place(clamp((e.clientX - r.left) / r.width, 0, 1), clamp((e.clientY - r.top) / r.height, 0, 1), true); tapCell(); });
  tp.addEventListener("pointerleave", () => { if (!auto && armed) place(0.5, 0.5, false); });

  // Scripted loop until someone touches it
  const path = [ // t, x, y, touching, tap
    [0, .5, .5, 0], [0.6, .5, .5, 1], [1.4, .17, .27, 1], [1.9, .17, .27, 1, 1], [2.6, .5, .27, 1], [3.1, .5, .27, 1, 1],
    [3.8, .83, .73, 1], [4.3, .83, .73, 1, 1], [5.0, .5, .73, 1], [5.5, .5, .73, 1, 1], [6.2, .5, .5, 0], [7.2, .5, .5, 0],
  ];
  const ease = (k) => (k < 0.5 ? 2 * k * k : 1 - Math.pow(-2 * k + 2, 2) / 2);
  let lastTapIdx = -1;
  const loop = (now) => {
    if (!auto && now - lastUser > 9000 && !armed) { auto = true; tp.classList.add("auto"); autoT = 0; }
    if (auto && !reduce) {
      autoT = (autoT + 1 / 60) % 7.2;
      let i = path.findIndex((p) => p[0] > autoT) - 1; if (i < 0) i = path.length - 1;
      const a = path[i], b = path[(i + 1) % path.length];
      const k = b[0] > a[0] ? ease((autoT - a[0]) / (b[0] - a[0])) : 0;
      const on = autoT > 0.5 && autoT < 6.3;
      if (on !== armed) { armed = on; opt.classList.toggle("down", on); hud.classList.toggle("on", on); }
      place(a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, !!a[3] && on);
      if (a[4] && lastTapIdx !== i) { lastTapIdx = i; tapCell(); }
      if (!a[4]) lastTapIdx = -1;
    }
    requestAnimationFrame(loop);
  };
  tp.classList.add("auto");
  requestAnimationFrame(loop);

  /* CONTROL PAD pinned section: three acts */
  const pad = $("#pad"), stage = $("#padStage"), acts = $$("#acts li"), pf = $(".pf"), cap = $("#phCap"), grid = $$(".ph-grid span"), slider = $(".ph-slider i"), ell = $(".ph-shape ellipse");
  const padScroll = () => {
    const r = pad.getBoundingClientRect();
    const total = pad.offsetHeight - innerHeight;
    const p = total > 0 ? clamp(-r.top / total, 0, 1) : 0;
    const act = p < 0.34 ? 0 : p < 0.67 ? 1 : 2;
    const local = act === 0 ? p / 0.34 : act === 1 ? (p - 0.34) / 0.33 : (p - 0.67) / 0.33;
    stage.dataset.act = act;
    acts.forEach((li, i) => li.classList.toggle("on", i === act));
    if (act === 0) {
      const seq = [[0, 1, "Mission Control", 50, 30], [1, 0, "Play / Pause", 17, 30], [2, 2, "Screenshot", 83, 30], [3, 4, "Show Desktop", 50, 72]];
      const s = seq[Math.min(seq.length - 1, Math.floor(local * seq.length))];
      grid.forEach((g, i) => g.classList.toggle("hot", i === s[1]));
      cap.textContent = s[2]; pf.style.left = s[3] + "%"; pf.style.top = s[4] + "%";
    } else if (act === 1) {
      const v = 0.15 + 0.8 * (1 - local);
      slider.style.setProperty("--v", v.toFixed(3));
      cap.textContent = "Volume " + Math.round(v * 100) + "%";
      pf.style.left = "92%"; pf.style.top = (12 + (1 - v) * 76) + "%";
    } else {
      ell.style.strokeDashoffset = (1 - clamp(local * 1.25, 0, 1)).toFixed(3);
      const a = -Math.PI / 2 + clamp(local * 1.25, 0, 1) * Math.PI * 2;
      pf.style.transition = "none";
      pf.style.left = 50 + 24 * Math.cos(a) + "%"; pf.style.top = 50 + 32 * Math.sin(a) + "%";
      cap.textContent = local > 0.8 ? "◯ Circle → Screenshot tool" : "Drawing…";
      requestAnimationFrame(() => (pf.style.transition = ""));
    }
  };
  addEventListener("scroll", padScroll, { passive: true }); padScroll();

  /* WINDOWS demo: drag to the top, drop into a zone */
  const desk = $("#desk"), bar = $("#deskBar"), ghost = $("#ghostZone"), hint = $("#deskHint");
  const layouts = [
    [[0, 0, .5, 1], [.5, 0, .5, 1]],
    [[0, 0, .667, 1], [.667, 0, .333, 1]],
    [[0, 0, .333, 1], [.333, 0, .334, 1], [.667, 0, .333, 1]],
    [[0, 0, .5, .5], [.5, 0, .5, .5], [0, .5, .5, .5], [.5, .5, .5, .5]],
  ];
  const G = 0.012;
  const zoneRect = (z) => ({ x: z[0] + G, y: z[1] + G, w: z[2] - 2 * G, h: z[3] - 2 * G });
  const setWin = (w, r) => { w.style.left = r.x * 100 + "%"; w.style.top = r.y * 100 + "%"; w.style.width = r.w * 100 + "%"; w.style.height = r.h * 100 + "%"; };
  let drag = null, target = null;
  $$(".win", desk).forEach((w) => {
    $(".wt", w).addEventListener("pointerdown", (e) => {
      e.preventDefault();
      const d = desk.getBoundingClientRect(), r = w.getBoundingClientRect();
      // restore size if it was snapped
      if (w.dataset.snapped) { w.style.width = "44%"; w.style.height = "50%"; delete w.dataset.snapped; }
      drag = { w, dx: Math.min(e.clientX - r.left, d.width * 0.3), dy: e.clientY - r.top, d };
      w.classList.add("dragging"); w.setPointerCapture(e.pointerId);
      hint.style.opacity = 0;
    });
    w.addEventListener("pointermove", (e) => {
      if (!drag || drag.w !== w) return;
      const { d } = drag;
      const x = (e.clientX - d.left - drag.dx) / d.width, y = (e.clientY - d.top - drag.dy) / d.height;
      w.style.left = x * 100 + "%"; w.style.top = clamp(y, 0, 0.9) * 100 + "%";
      const py = (e.clientY - d.top) / d.height, px = (e.clientX - d.left) / d.width;
      target = null;
      $$(".lay i", bar).forEach((i) => i.classList.remove("hot"));
      if (py < 0.3) {
        bar.classList.add("on");
        const hit = document.elementFromPoint(e.clientX, e.clientY);
        const lay = hit && hit.closest(".lay");
        if (lay) {
          const li = +lay.dataset.l, lr = lay.getBoundingClientRect();
          const lx = (e.clientX - lr.left) / lr.width, ly = (e.clientY - lr.top) / lr.height;
          const zi = layouts[li].findIndex((z) => lx >= z[0] && lx <= z[0] + z[2] && ly >= z[1] && ly <= z[1] + z[3]);
          if (zi >= 0) { target = { li, zi }; $$("i", lay)[zi].classList.add("hot"); }
        } else if (py < 0.05) target = { full: true };
      } else {
        bar.classList.remove("on");
        if (px < 0.03) target = { z: [0, 0, .5, 1] }; else if (px > 0.97) target = { z: [.5, 0, .5, 1] };
      }
      const z = target && (target.full ? [0, 0, 1, 1] : target.z || layouts[target.li][target.zi]);
      if (z) { const r = zoneRect(z); Object.assign(ghost.style, { left: r.x * 100 + "%", top: r.y * 100 + "%", width: r.w * 100 + "%", height: r.h * 100 + "%" }); ghost.classList.add("on"); }
      else ghost.classList.remove("on");
    });
    const end = () => {
      if (!drag || drag.w !== w) return;
      w.classList.remove("dragging"); ghost.classList.remove("on"); bar.classList.remove("on");
      $$(".lay i", bar).forEach((i) => i.classList.remove("hot"));
      if (target) {
        const zs = target.full ? [[0, 0, 1, 1]] : target.z ? [target.z] : layouts[target.li];
        const zi = target.full || target.z ? 0 : target.zi;
        setWin(w, zoneRect(zs[zi])); w.dataset.snapped = 1;
        if (soundOn) blip(520, 0.07);
        // Snap assist: the other window takes the next free zone
        const other = $$(".win", desk).find((o) => o !== w);
        if (zs.length > 1 && other) {
          const oz = zs[(zi + 1) % zs.length];
          setTimeout(() => { setWin(other, zoneRect(oz)); other.dataset.snapped = 1; }, 220);
          hint.textContent = "Snap assist filled the other zone"; hint.style.opacity = 1;
        } else { hint.textContent = "Drag it away to restore its size"; hint.style.opacity = 1; }
      }
      drag = null; target = null;
    };
    w.addEventListener("pointerup", end); w.addEventListener("pointercancel", end);
  });

  /* NOTCH demo */
  const bn = $("#bigNotch"), act = $("#bnActivity");
  const acts2 = {
    music: null,
    charge: '<span style="color:#3ddc84">⚡︎ 140 W</span><span>28.0 V · 5.00 A</span>',
    pods: '<span>🎧 AirPods Pro</span><span>L 56% · R 63%</span>',
  };
  $$("#notchChips button").forEach((b) => b.addEventListener("click", () => {
    $$("#notchChips button").forEach((x) => x.classList.toggle("on", x === b));
    const html = acts2[b.dataset.n];
    bn.classList.toggle("act", !!html);
    if (html) act.innerHTML = html;
  }));
  bn.addEventListener("click", () => bn.classList.toggle("open"));

  /* CLIPBOARD demo */
  const q = $("#clipQ"), items = $$("#clipList li");
  let sel = 0;
  const visible = () => items.filter((li) => li.style.display !== "none");
  const paint = () => { const v = visible(); items.forEach((li) => li.classList.remove("sel")); if (v[sel]) v[sel].classList.add("sel"); v.forEach((li, i) => ($("kbd", li).textContent = "⌘" + (i + 1))); };
  const pick = (li) => {
    li.classList.remove("copied"); void li.offsetWidth; li.classList.add("copied");
    const text = $("b", li).textContent;
    if (li.dataset.k === "text" && navigator.clipboard) navigator.clipboard.writeText(text).catch(() => {});
    $("small", li).dataset.o ||= $("small", li).textContent;
    $("small", li).textContent = li.dataset.k === "text" ? "Copied to your real clipboard ✓" : "Pasted ✓";
    setTimeout(() => ($("small", li).textContent = $("small", li).dataset.o), 1500);
  };
  q.addEventListener("input", () => {
    const s = q.value.toLowerCase();
    items.forEach((li) => (li.style.display = !s || li.textContent.toLowerCase().includes(s) || li.dataset.k.includes(s) ? "" : "none"));
    sel = 0; paint();
  });
  q.addEventListener("keydown", (e) => {
    const v = visible();
    if (e.key === "ArrowDown") { sel = Math.min(v.length - 1, sel + 1); paint(); e.preventDefault(); }
    if (e.key === "ArrowUp") { sel = Math.max(0, sel - 1); paint(); e.preventDefault(); }
    if (e.key === "Enter" && v[sel]) pick(v[sel]);
    if ((e.metaKey || e.ctrlKey) && /^[1-9]$/.test(e.key) && v[+e.key - 1]) { e.preventDefault(); sel = +e.key - 1; paint(); pick(v[sel]); }
  });
  items.forEach((li) => { li.addEventListener("mouseenter", () => { sel = visible().indexOf(li); paint(); }); li.addEventListener("click", () => pick(li)); });
  paint();

  /* HINGE demo */
  const hr = $("#hingeRange"), hd = $("#hingeDemo"), deg = $("#hingeDeg");
  const hinge = () => {
    const a = +hr.value;
    hd.style.setProperty("--a", a);
    hd.style.setProperty("--fade", clamp((40 - a) / 28, 0, 1).toFixed(2));
    deg.textContent = a + "°";
  };
  hr.addEventListener("input", hinge); hinge();
  // gently open on first view
  new IntersectionObserver((es, o) => es.forEach((e) => {
    if (!e.isIntersecting || reduce) return; o.disconnect();
    let a = 20; hr.value = a; hinge();
    const t = setInterval(() => { a += 3; hr.value = a; hinge(); if (a >= 110) clearInterval(t); }, 16);
  }), { threshold: 0.5 }).observe(hd);

  /* SLAP demo */
  const sm = $("#slapMac"), so = $("#slapOut");
  let lastSlap = 0, slapTimer;
  sm.addEventListener("click", () => {
    const now = performance.now();
    sm.classList.remove("hit"); void sm.offsetWidth; sm.classList.add("hit");
    thud();
    clearTimeout(slapTimer);
    if (now - lastSlap < 450) { so.textContent = "Double slap → screen locked 🔒"; lastSlap = 0; }
    else { lastSlap = now; slapTimer = setTimeout(() => (so.textContent = "Slap → music paused ⏸"), 460); so.textContent = "…"; }
  });

  /* MENU BAR demo: a gentle random walk */
  const g = $("#mbGraph").getContext("2d"), hist = Array(11).fill(0.15), cores = $("#cores");
  for (let i = 0; i < 12; i++) cores.appendChild(document.createElement("i"));
  let cpu = 0.14, mem = 0.61;
  const procs = [["Safari", 18], ["Xcode", 9], ["Music", 2], ["Tactile", 1.2], ["Mail", 0.8]];
  const stat = () => {
    cpu = clamp(cpu + (Math.random() - 0.48) * 0.12, 0.04, 0.85);
    mem = clamp(mem + (Math.random() - 0.5) * 0.01, 0.5, 0.75);
    hist.push(cpu); hist.shift();
    g.clearRect(0, 0, 44, 32); g.fillStyle = "#fff";
    hist.forEach((v, i) => { const h = Math.max(2, v * 30); g.fillRect(i * 4, 32 - h, 2.6, h); });
    const pct = Math.round(cpu * 100) + "%";
    $("#mbCpu").textContent = pct; $("#mmBig").textContent = pct; $("#mbMem").textContent = Math.round(mem * 100) + "%";
    $("#mbTemp").textContent = Math.round(42 + cpu * 30) + "°";
    $("#mbUp").textContent = "↑ " + Math.round(4 + Math.random() * 40) + "K"; $("#mbDown").textContent = "↓ " + (Math.random() * 3).toFixed(1) + "M";
    $$("i", cores).forEach((c, i) => (c.style.height = clamp(cpu * (i < 4 ? 140 : 70) * (0.5 + Math.random()), 4, 100) + "%"));
    procs.forEach((p) => (p[1] = clamp(p[1] + (Math.random() - 0.5) * 4, 0.3, 40)));
    $("#procs").innerHTML = [...procs].sort((a, b) => b[1] - a[1]).slice(0, 3).map((p) => `<li>${p[0]} <span>${p[1].toFixed(1)}%</span></li>`).join("");
    const hero = $("#mbcpu b"); if (hero) hero.textContent = pct;
  };
  stat(); setInterval(stat, 1500);

  /* Power sparkline */
  const sp = $("#spark"), pts = Array.from({ length: 40 }, () => 25);
  setInterval(() => {
    pts.push(clamp(pts[pts.length - 1] + (Math.random() - 0.5) * 14, 6, 44)); pts.shift();
    sp.setAttribute("d", pts.map((y, i) => (i ? "L" : "M") + (i * 200 / 39).toFixed(1) + " " + y.toFixed(1)).join(" "));
  }, 400);

  /* Download button: straight to the newest DMG when the API answers */
  fetch("https://api.github.com/repos/RaksaOC/Tactile/releases/latest").then((r) => r.ok && r.json()).then((j) => {
    const dmg = j && j.assets && j.assets.find((a) => a.name.endsWith(".dmg"));
    if (dmg) { $("#dlBtn").href = dmg.browser_download_url; $("#dlBtn").textContent = "Download Tactile " + j.tag_name.replace(/^v/, ""); }
  }).catch(() => {});

  /* Nav background on scroll */
  const nav = $("#nav");
  addEventListener("scroll", () => nav.classList.toggle("scrolled", scrollY > 40), { passive: true });
})();
