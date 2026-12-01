@extends('layouts.base')
@section('titulo', 'Mi perfil')
@section('contenido')
<div class="cab-perfil"><div><a href="{{ route('inicio') }}">←</a> <b>Mi Perfil</b></div></div>
<main class="col">
    <section class="ficha">
        <div class="id">
            <div class="avatar">{{ mb_strtoupper(mb_substr($usuario->name, 0, 1)) }}</div>
            <div><b>{{ $usuario->name }}</b><br><small>{{ $usuario->email }}</small><br>
                <span class="pill">Nivel {{ $usuario->nivel }}</span> <small>⚡ {{ $usuario->xp }} XP</small></div>
        </div>
        <p style="display:flex;justify-content:space-between;margin:12px 0 4px"><small>Nivel {{ $usuario->nivel }} → {{ $usuario->nivel + 1 }}</small>
            <small>{{ config('ecowarriors.xp_por_nivel') - $usuario->xp_nivel }} XP para siguiente nivel</small></p>
        <div class="barra" style="background:#dbe9e3"><i style="width:{{ $usuario->xp_nivel }}%;background:var(--v3)"></i></div>
        <div class="stats">
            <div>{{ $modulos }}<small>Módulos</small></div>
            <div>{{ $logros->where('ok', true)->count() }}/{{ $logros->count() }}<small>Logros</small></div>
            <div>{{ $usuario->xp }}<small>XP total</small></div>
            <div>{{ $usuario->racha }} 🔥<small>Racha</small></div>
        </div>
    </section>

    <nav class="tabs">
        <a class="{{ $tab === 'logros' ? 'on' : '' }}" href="{{ route('perfil') }}">🏅 Logros</a>
        <a class="{{ $tab === 'config' ? 'on' : '' }}" href="{{ route('perfil', ['tab' => 'config']) }}">⚙️ Configuración</a>
    </nav>

    @if ($tab === 'config')
        @if (session('ok'))<div class="ok-msg">{{ session('ok') }}</div>@endif
        @foreach ($errors->all() as $e)<x-alerta>{{ $e }}</x-alerta>@endforeach

        <div class="grupo"><h4>CUENTA</h4>
            <p>Correo: <b>{{ $usuario->email }}</b></p>
            <details><summary>Editar nombre</summary>
                <form method="POST" action="{{ route('perfil.nombre') }}">@csrf
                    <input type="text" name="name" value="{{ old('name', $usuario->name) }}" required>
                    <x-boton>Guardar nombre</x-boton></form></details>
            <details><summary>Cambiar contraseña</summary>
                <form method="POST" action="{{ route('perfil.clave') }}">@csrf
                    <label>Contraseña actual</label><input type="password" name="actual" required>
                    <label>Nueva contraseña</label><input type="password" name="password" required>
                    <label>Confirmar</label><input type="password" name="password_confirmation" required>
                    <x-boton>Cambiar contraseña</x-boton></form></details>
        </div>

        <form method="POST" action="{{ route('perfil.preferencias') }}" onchange="this.submit()">
            @csrf
            <div class="grupo"><h4>NOTIFICACIONES</h4>
                <x-interruptor nombre="push" titulo="Notificaciones push" :activo="$usuario->pref('push', true)" />
                <x-interruptor nombre="correos" titulo="Correos de progreso" :activo="$usuario->pref('correos', true)" />
            </div>
            <div class="grupo"><h4>PREFERENCIAS</h4>
                <x-interruptor nombre="oscuro" titulo="Modo oscuro" :activo="$usuario->pref('oscuro', false)" />
                <x-interruptor nombre="sonido" titulo="Efectos de sonido" :activo="$usuario->pref('sonido', true)" />
                <x-interruptor nombre="racha" titulo="Mostrar racha" :activo="$usuario->pref('racha', true)" />
                <div class="pref"><div><b>Idioma</b><small>{{ ['es' => 'Español', 'en' => 'English', 'pt' => 'Português'][$usuario->pref('idioma', 'es')] }}</small></div>
                    <div class="idiomas">@foreach (['es', 'en', 'pt'] as $i)<button name="idioma" value="{{ $i }}" class="{{ $usuario->pref('idioma', 'es') === $i ? 'on' : '' }}">{{ strtoupper($i) }}</button>@endforeach</div></div>
            </div>
        </form>

        <div class="grupo peligro"><h4 style="color:#d33">ZONA DE PELIGRO</h4>
            <form method="POST" action="{{ route('salir') }}">@csrf<button>Cerrar sesión →</button></form>
            <details><summary style="color:#d33">Eliminar cuenta</summary>
                <form method="POST" action="{{ route('perfil.eliminar') }}"
                      onsubmit="return confirm('Esto borra tu cuenta y tu progreso. ¿Continuar?')">@csrf
                    <label>Escribe tu contraseña para confirmar</label><input type="password" name="actual" required>
                    <x-boton>Eliminar mi cuenta</x-boton></form></details>
        </div>
    @else
        <p><small><b>{{ $logros->where('ok', true)->count() }}/{{ $logros->count() }} LOGROS</b></small></p>
        @foreach ($logros as $l)
            <div class="logro {{ $l['ok'] ? '' : 'no' }}">
                <span>{{ $l['ok'] ? $l['icono'] : '🔒' }}</span>
                <div><b>{{ $l['titulo'] }}</b><br><small>{{ $l['texto'] }}</small></div>
            </div>
        @endforeach
    @endif
</main>
<x-navegacion activo="perfil" />
@endsection
