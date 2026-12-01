// Reto diario "Atrapa y Clasifica": caen residuos y el usuario los arrastra a su contenedor.
(() => {
  const modal = document.getElementById('reto');
  if (!modal) return;
  const q = s => modal.querySelector(s);
  const campo = q('#campo'), cubos = [...modal.querySelectorAll('.cubo')];
  const SON = modal.dataset.sonido === '1', META = +modal.dataset.meta;
  const ITEMS = [['🍌','organico'],['🍎','organico'],['🥬','organico'],['🥚','organico'],
    ['🧴','reciclable'],['📰','reciclable'],['🥫','reciclable'],['🍶','reciclable'],
    ['🍬','no'],['🧻','no'],['🧽','no'],['🪥','no'],
    ['🔋','peligroso'],['💡','peligroso'],['💊','peligroso'],['🧪','peligroso']];
  let ctx, puntos, tiempo, activos = [], jugando = false, arrastre = null, tTimer, sTimer, raf;

  const beep = f => { if (!SON) return; try { ctx ??= new (window.AudioContext || window.webkitAudioContext)();
    const o = ctx.createOscillator(); o.frequency.value = f; o.connect(ctx.destination); o.start(); o.stop(ctx.currentTime + .1); } catch (e) {} };
  const mostrar = id => ['intro','juego','fin'].forEach(s => q('#reto-' + s).hidden = s !== id);
  const hud = () => { q('#t').textContent = tiempo; q('#p').textContent = puntos; };
  const abrir = () => { modal.hidden = false; mostrar('intro'); };
  const detener = () => { jugando = false; clearInterval(tTimer); clearInterval(sTimer); cancelAnimationFrame(raf); };
  const quitar = it => { it.el.remove(); activos = activos.filter(a => a !== it); };
  const pos = it => { it.el.style.left = it.x + 'px'; it.el.style.top = it.y + 'px'; };

  document.querySelectorAll('[data-reto]').forEach(b => {
    b.addEventListener('click', abrir);
    b.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); abrir(); } });
  });
  q('#reto-no').onclick = () => { detener(); modal.hidden = true; };
  q('#reto-ini').onclick = iniciar; q('#reto-otra').onclick = iniciar;
  q('#reto-cerrar').onclick = () => location.reload(); // refresca XP y racha

  function crear() {
    const [emoji, cat] = ITEMS[Math.floor(Math.random() * ITEMS.length)];
    const el = document.createElement('div'); el.className = 'item'; el.textContent = emoji;
    const it = { el, cat, x: Math.random() * (campo.clientWidth - 50), y: -46, v: 60 + (60 - tiempo) };
    el.addEventListener('pointerdown', e => { e.preventDefault(); arrastre = it; });
    pos(it); campo.appendChild(el); activos.push(it);
  }
  function iniciar() {
    campo.querySelectorAll('.item').forEach(e => e.remove());
    puntos = 0; tiempo = 60; activos = []; arrastre = null; jugando = true; hud(); mostrar('juego');
    tTimer = setInterval(() => { tiempo--; hud(); if (tiempo <= 0) terminar(); }, 1000);
    sTimer = setInterval(crear, 1700); crear();
    let ult = performance.now();
    const paso = t => {
      if (!jugando) return;
      const dt = (t - ult) / 1000; ult = t;
      for (const it of [...activos]) {
        if (it === arrastre) continue;
        it.y += it.v * dt; pos(it);
        if (it.y > campo.clientHeight - 78) { puntos -= 2; quitar(it); hud(); } // se perdió
      }
      raf = requestAnimationFrame(paso);
    };
    raf = requestAnimationFrame(paso);
  }
  window.addEventListener('pointermove', e => {
    if (!arrastre) return;
    const r = campo.getBoundingClientRect();
    arrastre.x = e.clientX - r.left - 23; arrastre.y = e.clientY - r.top - 23; pos(arrastre);
  });
  window.addEventListener('pointerup', e => {
    if (!arrastre) return;
    const it = arrastre; arrastre = null;
    const cubo = cubos.find(c => { const r = c.getBoundingClientRect();
      return e.clientX >= r.left && e.clientX <= r.right && e.clientY >= r.top && e.clientY <= r.bottom; });
    if (!cubo) return;
    const ok = cubo.dataset.cat === it.cat;
    puntos += ok ? 10 : -5; beep(ok ? 660 : 200);
    cubo.classList.add(ok ? 'bien' : 'mal'); setTimeout(() => cubo.classList.remove('bien', 'mal'), 300);
    quitar(it); hud();
  });
  function terminar() {
    detener(); mostrar('fin'); q('#fin-p').textContent = puntos; q('#fin-m').textContent = 'Guardando resultado…';
    fetch(modal.dataset.url, { method: 'POST',
      headers: { 'Content-Type': 'application/json', 'Accept': 'application/json',
                 'X-CSRF-TOKEN': document.querySelector('meta[name=csrf-token]').content },
      body: JSON.stringify({ puntaje: puntos }) })
      .then(r => r.json())
      .then(d => q('#fin-m').textContent = d.xp ? `¡Ganaste! +${d.xp} XP` : d.gano
        ? 'Ya reclamaste el XP del reto de hoy.' : `Necesitas ${META} puntos para ganar. ¡Inténtalo otra vez!`)
      .catch(() => q('#fin-m').textContent = 'No se pudo guardar el resultado.');
  }
})();
