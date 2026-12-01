@extends('layouts.base')
@section('titulo', 'Inicio')
@section('contenido')
<main class="app">
    <x-barra-superior :usuario="$usuario" />
    <div class="inicio-grid">
        <section class="bienvenida">
            <div style="flex:1">
                <small>Tu expedición continúa</small>
                <h2>Hola, {{ Str::before($usuario->name, ' ') }}</h2>
                <small>Completa una misión y mantén vivo tu progreso.</small>
                <x-barra-xp :usuario="$usuario" />
            </div>
            <div class="nivel"><div>{{ $usuario->nivel }}<br><small>NIVEL</small></div></div>
        </section>
        <section class="reto" data-reto role="button" tabindex="0">
            <span style="font-size:32px">🗑️</span>
            <div><b>Atrapa y Clasifica</b><small>Clasifica residuos · 60 segundos · +{{ config('ecowarriors.reto_xp') }} XP si ganas</small></div>
            <span class="btn">¡JUGAR!</span>
        </section>
    </div>
    <h2 class="h-mod">Elige tu módulo</h2>
    <div class="mods">
        @foreach ($modulos as $m)
            @php $libre = $m->disponible; @endphp
            <a class="mod {{ $libre ? '' : 'prox' }}" style="--c: {{ $m->color }}" href="{{ $libre ? route('modulo.mapa', $m) : '#' }}">
                <span class="mod-i">{{ $m->icono }}</span>
                <div>
                    <b>{{ $m->nombre }}</b>
                    <small>{{ $m->descripcion }}</small>
                    @if ($libre)
                        <div class="barra"><i style="width: {{ $m->lecciones_count ? round($m->hechas / $m->lecciones_count * 100) : 0 }}%"></i></div>
                        <small>{{ $m->hechas }}/{{ $m->lecciones_count }} lecciones · 3 niveles</small>
                    @else
                        <span class="prox-b">🔒 Próximamente disponible</span>
                    @endif
                </div>
            </a>
        @endforeach
    </div>
</main>
<x-navegacion activo="inicio" />
@endsection
