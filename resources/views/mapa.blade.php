@extends('layouts.base')
@section('titulo', $modulo->nombre)
@section('contenido')
@php
    $zonas = [
        1 => ['🌱 Nivel 1 — Semilla', ['🌳', '🦋', '🌼', '🐝']],
        2 => ['🌿 Nivel 2 — Bosque', ['🌲', '🍄', '🦌', '🐿️']],
        3 => ['🌊 Nivel 3 — Océano', ['🌊', '🐠', '🐋', '🐢']],
    ];
@endphp
<div class="mundo">
    <header class="mundo-top">
        <a href="{{ route('inicio') }}">←</a>
        <div><b>{{ $modulo->icono }} {{ $modulo->nombre }}</b><small>{{ $hechas }}/{{ $total }} lecciones · 3 niveles</small></div>
        <span class="chip en"><small>ENERGÍA</small>{{ $usuario->xp }} XP</span>
    </header>
    @includeIf('briefing.' . $modulo->slug)
    <div class="mundo-zonas">
        @foreach ($niveles as $n => $lecs)
            <section class="zona z{{ $n }}">
                @if ($n === 1)<div class="nubes"><i style="top:30px">☁️</i><i style="top:230px;animation-delay:-10s">☁️</i></div>@endif
                <div class="deco">@foreach ($zonas[$n][1] as $e)<i>{{ $e }}</i>@endforeach</div>
                <h3 class="zona-t">{{ $zonas[$n][0] }}</h3>
                @foreach ($lecs as $l)
                    <a class="nodo {{ $l->hecha ? 'hecha' : ($l->actual ? 'act' : ($l->abierta ? '' : 'bloq')) }}" href="{{ route('leccion.show', $l) }}">
                        <span class="circ">{{ $l->hecha ? '✅' : ($l->abierta ? $l->icono : '🔒') }}</span>
                        @if ($l->actual)<span class="empieza">¡Empieza aquí!</span>@endif
                        <span>{{ $l->titulo }}</span>
                    </a>
                @endforeach
            </section>
        @endforeach
    </div>
</div>
<x-navegacion activo="expedicion" />
@endsection
