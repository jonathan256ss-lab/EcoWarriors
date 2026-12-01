@props(['activo' => 'inicio'])
{{-- Menú lateral para pantallas anchas (en celular se usa la barra de abajo) --}}
<aside class="side">
    <div class="side-logo"><x-logo :tam="44" /><div><b>ECOWARRIORS</b><small>Academia ambiental</small></div></div>
    <a class="{{ $activo === 'inicio' ? 'on' : '' }}" href="{{ route('inicio') }}">🏠 Inicio</a>
    <a class="{{ $activo === 'expedicion' ? 'on' : '' }}" href="{{ route('expedicion') }}">🗺️ Expedición</a>
    <button type="button" class="side-reto" data-reto>🎯 Reto diario</button>
    <a class="{{ $activo === 'perfil' ? 'on' : '' }}" href="{{ route('perfil') }}">👤 Perfil</a>
    <div class="side-xp">⚡ {{ auth()->user()->xp }} XP · Nivel {{ auth()->user()->nivel }}</div>
    <form method="POST" action="{{ route('salir') }}">@csrf<button class="side-salir">Cerrar sesión</button></form>
</aside>
<nav class="nav">
    <a class="{{ $activo === 'inicio' ? 'on' : '' }}" href="{{ route('inicio') }}"><span>🏠</span>Inicio</a>
    <a class="{{ $activo === 'expedicion' ? 'on' : '' }}" href="{{ route('expedicion') }}"><span>🗺️</span>Expedición</a>
    <button type="button" class="reto-btn" data-reto aria-label="Reto diario">🎯</button>
    <a class="{{ $activo === 'perfil' ? 'on' : '' }}" href="{{ route('perfil') }}"><span>👤</span>Perfil</a>
</nav>

{{-- Reto diario: "Atrapa y Clasifica" (la lógica está en public/js/reto.js) --}}
<div id="reto" class="modal" hidden data-url="{{ route('reto') }}" data-meta="{{ config('ecowarriors.reto_meta') }}"
     data-sonido="{{ auth()->user()->pref('sonido', true) ? 1 : 0 }}">
    <div class="modal-caja">
        <section id="reto-intro">
            <div style="font-size:54px">🗑️</div>
            <h2>¡Atrapa y Clasifica!</h2>
            <p>Arrastra cada residuo al contenedor correcto antes de que caiga. ¡60 segundos!</p>
            <div class="cats">
                <div class="cat c-organico">🌱 Orgánico</div><div class="cat c-reciclable">♻️ Reciclable</div>
                <div class="cat c-no">⚫ No aprovechable</div><div class="cat c-peligroso">⚠️ Peligroso</div>
            </div>
            <p><small>✅ Correcto: +10 pts · ❌ Error: −5 pts · ⏱️ Perdido: −2 pts</small></p>
            <button type="button" id="reto-ini" class="btn" style="width:100%">🎮 ¡EMPEZAR JUEGO!</button>
            <button type="button" id="reto-no" class="enlace">Ahora no</button>
        </section>
        <section id="reto-juego" hidden>
            <div class="hud"><span>⏱️ <span id="t">60</span> s</span><span>⭐ <span id="p">0</span> pts</span></div>
            <div id="campo">
                <div class="cubos">
                    <div class="cubo c-organico" data-cat="organico">🌱<br>Orgánico</div>
                    <div class="cubo c-reciclable" data-cat="reciclable">♻️<br>Reciclable</div>
                    <div class="cubo c-no" data-cat="no">⚫<br>No aprov.</div>
                    <div class="cubo c-peligroso" data-cat="peligroso">⚠️<br>Peligroso</div>
                </div>
            </div>
        </section>
        <section id="reto-fin" hidden>
            <div style="font-size:54px">🏁</div>
            <h2><span id="fin-p">0</span> puntos</h2>
            <p id="fin-m"></p>
            <button type="button" id="reto-otra" class="btn" style="width:100%">Jugar otra vez</button>
            <button type="button" id="reto-cerrar" class="enlace">Cerrar</button>
        </section>
    </div>
</div>
<script src="{{ asset('js/reto.js') }}" defer></script>
