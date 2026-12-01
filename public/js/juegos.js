// Motor de minijuegos: quiz, memoria, parejas, clasificar y ordenar.
(() => {
  const J = window.JUEGO, raiz = document.getElementById('juego');
  if (!J || !raiz) return;
  let errores = 0;
  const esc = s => String(s).replace(/[&<>"]/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
  const mezclar = a => [...a].sort(() => Math.random() - .5);
  const centro = el => { const r = el.getBoundingClientRect(); return [r.left + r.width / 2, r.top + r.height / 2]; };
  const barra = (n, t) => { document.getElementById('prog').style.width = (n / t * 100) + '%'; };
  const confeti = (x, y) => { for (let i = 0; i < 10; i++) { const s = document.createElement('span');
    s.className = 'conf'; s.textContent = ['⭐','🌿','✨','🍃'][i % 4]; s.style.left = x + 'px'; s.style.top = y + 'px';
    s.style.setProperty('--dx', (Math.random() * 160 - 80) + 'px'); document.body.appendChild(s); setTimeout(() => s.remove(), 900); } };
  const enviar = campos => { const f = document.getElementById('envio');
    for (const [k, v] of Object.entries(campos)) { const i = document.createElement('input'); i.type = 'hidden'; i.name = k; i.value = v; f.appendChild(i); }
    f.submit(); };
  const fin = campos => { barra(1, 1); raiz.innerHTML = '<div class="fin">🎉<h2>¡Lo lograste!</h2><p>Calculando tus puntos…</p></div>';
    setTimeout(() => enviar(campos), 900); };
  const fallo = b => { errores++; b.classList.add('mal'); setTimeout(() => b.classList.remove('mal'), 400); };

  const juegos = {
    quiz() {
      const P = J.datos, resp = {}; let i = 0, combo = 0;
      const pintar = () => {
        barra(i, P.length); const p = P[i];
        raiz.innerHTML = `<div class="q-card"><small>Pregunta ${i + 1} de ${P.length}</small><h2>${esc(p.texto)}</h2>
          <div class="ops">${p.ops.map((o, k) => `<button class="o o${k % 4}" data-k="${k}">${esc(o)}</button>`).join('')}</div>
          <p class="combo">${combo > 1 ? '🔥 Racha x' + combo : ''}</p></div>`;
        raiz.querySelectorAll('.o').forEach(b => b.onclick = () => {
          raiz.querySelectorAll('.o').forEach(x => x.disabled = true);
          const k = +b.dataset.k, ok = k === p.correcta; resp['r[' + p.id + ']'] = k;
          b.classList.add(ok ? 'bien' : 'mal');
          if (!ok) raiz.querySelector(`[data-k="${p.correcta}"]`).classList.add('bien');
          combo = ok ? combo + 1 : 0; if (ok) confeti(...centro(b));
          setTimeout(() => ++i < P.length ? pintar() : fin(resp), 1000);
        });
      };
      pintar();
    },
    parejas() {
      const P = J.datos; let sel = null, hechas = 0;
      raiz.innerHTML = `<h2 class="t">Une cada concepto con su definición</h2><div class="parejas">
        <div>${P.map(p => `<button class="pj izq" data-k="${esc(p[1])}">${esc(p[0])}</button>`).join('')}</div>
        <div>${mezclar(P).map(p => `<button class="pj der" data-k="${esc(p[1])}">${esc(p[1])}</button>`).join('')}</div></div>`;
      raiz.querySelectorAll('.pj').forEach(b => b.onclick = () => {
        if (b.classList.contains('izq')) { raiz.querySelectorAll('.izq').forEach(x => x.classList.remove('sel')); sel = b; b.classList.add('sel'); return; }
        if (!sel) return;
        if (sel.dataset.k === b.dataset.k) { sel.classList.replace('sel', 'ok'); b.classList.add('ok'); confeti(...centro(b)); sel = null;
          barra(++hechas, P.length); if (hechas === P.length) fin({ errores }); }
        else fallo(b);
      });
    },
    memoria() {
      const P = J.datos; let abiertas = [], hechas = 0, bloqueo = false;
      const cartas = mezclar(P.flatMap((p, i) => [{ i, t: p[0], e: true }, { i, t: p[1] }]));
      raiz.innerHTML = `<h2 class="t">Encuentra cada pareja</h2><div class="mem">${cartas.map((c, n) =>
        `<button class="carta" data-n="${n}"><span class="cara">❔</span><span class="dorso${c.e ? ' emo' : ''}">${esc(c.t)}</span></button>`).join('')}</div>`;
      raiz.querySelectorAll('.carta').forEach(b => b.onclick = () => {
        if (bloqueo || b.classList.contains('vol')) return;
        b.classList.add('vol'); abiertas.push(b);
        if (abiertas.length < 2) return;
        const [a, c] = abiertas.map(x => cartas[x.dataset.n]);
        if (a.i === c.i) { abiertas.forEach(x => x.classList.add('ok')); abiertas = []; confeti(...centro(b));
          barra(++hechas, P.length); if (hechas === P.length) fin({ errores }); }
        else { errores++; bloqueo = true; setTimeout(() => { abiertas.forEach(x => x.classList.remove('vol')); abiertas = []; bloqueo = false; }, 800); }
      });
    },
    clasificar() {
      const C = J.datos.categorias, I = J.datos.items; let i = 0;
      const pintar = () => {
        barra(i, I.length);
        raiz.innerHTML = `<h2 class="t">¿A qué grupo pertenece?</h2><div class="gran">${esc(I[i][0])}</div>
          <div class="cubos2">${C.map((c, k) => `<button class="o o${k}" data-k="${k}">${esc(c)}</button>`).join('')}</div>`;
        raiz.querySelectorAll('.o').forEach(b => b.onclick = () => {
          if (+b.dataset.k === I[i][1]) { confeti(...centro(b)); ++i < I.length ? pintar() : fin({ errores }); }
          else fallo(b);
        });
      };
      pintar();
    },
    ordenar() {
      const P = J.datos; let n = 0;
      raiz.innerHTML = `<h2 class="t">Toca los pasos en el orden correcto</h2>
        <ol class="slots">${P.map(() => '<li class="slot"></li>').join('')}</ol>
        <div class="chips">${mezclar(P).map(t => `<button class="chip2">${esc(t)}</button>`).join('')}</div>`;
      const slots = raiz.querySelectorAll('.slot');
      raiz.querySelectorAll('.chip2').forEach(b => b.onclick = () => {
        if (b.textContent !== P[n]) return fallo(b);
        slots[n].textContent = b.textContent; slots[n].classList.add('lleno'); b.remove();
        confeti(...centro(slots[n])); barra(++n, P.length); if (n === P.length) fin({ errores });
      });
    },
  };
  (juegos[J.tipo] || juegos.quiz)();
})();
