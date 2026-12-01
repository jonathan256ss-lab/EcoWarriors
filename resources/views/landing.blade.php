@extends('layouts.base')
@section('titulo', 'Academia ambiental')
@section('contenido')
<div class="lp">
    <header class="lp-top">
        <div class="lp-marca"><x-logo :tam="46" /><div><b>ECOWARRIORS</b><small>ACADEMIA AMBIENTAL</small></div></div>
        @auth
            <x-boton :href="route('inicio')" :secundario="true">Mi expedición</x-boton>
        @else
            <x-boton :href="route('login')" :secundario="true">Iniciar sesión</x-boton>
        @endauth
    </header>
    <main class="lp-main">
        <section>
            <span class="lp-pill">APRENDE HACIENDO</span>
            <h1>Convierte tus ideas en <em>acción positiva.</em></h1>
            <p class="lp-sub">Descubre el planeta a través de rutas interactivas, minijuegos y retos que transforman lo aprendido en hábitos reales.</p>
            <div class="acciones">
                @auth
                    <x-boton :href="route('inicio')">Continuar la expedición →</x-boton>
                @else
                    <button type="button" id="btn-comenzar" class="btn">Comenzar la expedición →</button>
                    <x-boton :href="route('login')" :secundario="true">Ya tengo cuenta</x-boton>
                @endauth
            </div>
            <div class="lp-dato"><span>DATO VIVO</span><b id="dato">Solo el 3% del agua de la Tierra es agua dulce.</b></div>
        </section>
        <section class="escena" aria-label="Planeta Tierra animado">
            <div class="mundo-w">
                <div class="orbita o1"></div>
                <div class="brote"></div>
                <div class="planeta"><div class="tierra"></div></div>
            </div>
            <div class="lp-card c1"><b>🍃</b><div><span class="l"></span><span class="l c"></span></div></div>
            <div class="lp-card c2"><b>➕</b><div><span class="l"></span><span class="l c"></span></div></div>
            <div class="lp-prog"><b>72%</b><div class="bm"><i></i></div><small>MISIÓN COMPLETADA</small></div>
            <div class="lp-stats">
                <div><b>{{ $estudiantes }}</b><small>estudiantes</small></div>
                <div><b>{{ $lecciones }}</b><small>lecciones</small></div>
                <div><b>{{ $modulos }}</b><small>rutas</small></div>
            </div>
        </section>
    </main>
</div>

{{-- Bienvenida: se abre con "Comenzar la expedición" --}}
<div id="bienvenida" class="modal" hidden data-registro="{{ route('registro') }}">
    <div class="modal-caja wm">
        <div class="wm-paso">
            <div style="font-size:54px">🌍</div>
            <h2>¡Bienvenido, guerrero!</h2>
            <p>EcoWarriors es una academia ambiental donde aprendes jugando. Recorrerás un mapa con lecciones cortas, minijuegos y un reto diario que convierten lo que aprendes en hábitos reales.</p>
            <p>Ganas XP, subes de nivel y mantienes tu racha mientras cuidas el planeta.</p>
        </div>
        <div class="wm-paso" hidden>
            <h2>¿Qué vas a aprender?</h2>
            <div class="wm-lista">
                <div class="wm-it"><span>🎓</span><div><b>Módulo educativo</b><br><small>Fundamentos del cuidado ambiental</small></div></div>
                <div class="wm-it"><span>♻️</span><div><b>Clasificación de residuos</b><br><small>Aprende a separar y reciclar</small></div></div>
                <div class="wm-it"><span>💧</span><div><b>Recursos naturales</b><br><small>Agua, suelo, bosques y energía</small></div></div>
                <div class="wm-it"><span>🌡️</span><div><b>Cambio climático</b><br><small>Causas, efectos y soluciones</small></div></div>
            </div>
            <p><small>Cada módulo tiene 3 niveles. Los últimos tres llegarán pronto.</small></p>
        </div>
        <div class="wm-paso" hidden>
            <h2>Tres ideas para empezar</h2>
            <div class="wm-lista">
                <div class="wm-it"><span>🌍</span><div><b>Medio ambiente</b><br><small>Todo lo que nos rodea: aire, agua, suelo, seres vivos y ciudades.</small></div></div>
                <div class="wm-it"><span>🕸️</span><div><b>Ecosistema</b><br><small>Seres vivos que interactúan entre sí y con su entorno.</small></div></div>
                <div class="wm-it"><span>♻️</span><div><b>Sostenibilidad</b><br><small>Usar los recursos de hoy sin quitárselos al mañana.</small></div></div>
            </div>
        </div>
        <div class="wm-pie">
            <button type="button" class="enlace" id="wm-atras">Atrás</button>
            <span class="puntos"><i></i><i></i><i></i></span>
            <button type="button" class="btn" id="wm-sig">Siguiente</button>
        </div>
    </div>
</div>
<script>
(() => {
    const datos = ['Solo el 3% del agua de la Tierra es agua dulce.', 'Cada minuto se pierden 40 campos de fútbol de bosque.',
        'Cerca de un millón de especies están en riesgo de extinción.', 'El 71% de la superficie terrestre está cubierta por agua.'];
    const d = document.getElementById('dato'); let n = 0;
    setInterval(() => { d.style.opacity = 0; setTimeout(() => { d.textContent = datos[n = (n + 1) % datos.length]; d.style.opacity = 1; }, 400); }, 5000);

    const btn = document.getElementById('btn-comenzar'); if (!btn) return;
    const m = document.getElementById('bienvenida'), pasos = [...m.querySelectorAll('.wm-paso')], pts = [...m.querySelectorAll('.puntos i')];
    const atras = document.getElementById('wm-atras'), sig = document.getElementById('wm-sig'); let p = 0;
    const ir = i => { p = i; pasos.forEach((e, k) => e.hidden = k !== p); pts.forEach((e, k) => e.classList.toggle('on', k === p));
        atras.style.visibility = p ? 'visible' : 'hidden'; sig.textContent = p === pasos.length - 1 ? '¡Crear mi cuenta!' : 'Siguiente'; };
    btn.onclick = () => { m.hidden = false; ir(0); };
    atras.onclick = () => ir(p - 1);
    sig.onclick = () => p < pasos.length - 1 ? ir(p + 1) : location.href = m.dataset.registro;
    m.addEventListener('click', e => { if (e.target === m) m.hidden = true; });
    document.addEventListener('keydown', e => { if (e.key === 'Escape') m.hidden = true; });
})();
</script>
@endsection
