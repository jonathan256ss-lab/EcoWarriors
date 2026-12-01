@extends('layouts.base')
@section('titulo', $leccion->titulo)
@section('contenido')
@php
    $juego = ['tipo' => $leccion->tipo, 'datos' => $leccion->tipo === 'quiz'
        ? $leccion->preguntas->map(fn ($p) => ['id' => $p->id, 'texto' => $p->texto, 'ops' => $p->opciones, 'correcta' => $p->correcta])->values()
        : $leccion->contenido];
    $r = session('resultado');
@endphp
<div class="jpag f-{{ $leccion->tipo }}">
    <div class="flota-bg"><i>🍃</i><i>💧</i><i>🦋</i><i>🌎</i><i>☀️</i></div>
    <header class="jtop">
        <a href="{{ route('modulo.mapa', $leccion->modulo_id) }}">←</a>
        <div class="jbarra"><i id="prog"></i></div>
        <span>⚡ {{ $leccion->max_puntos }}</span>
    </header>
    <div class="jtit">
        <span class="ic">{{ $leccion->icono }}</span>
        <h1 style="font-size:22px;margin:4px 0 2px">{{ $leccion->titulo }}</h1>
        <small>Nivel {{ $leccion->nivel_num }} · {{ $leccion->nivel }}</small>
    </div>
    @if ($r)
        <div id="juego"><div class="q-card" style="text-align:center">
            <div style="font-size:64px">{{ $r['nuevo'] ? '🎉' : '👏' }}</div>
            <h2>{{ $r['nuevo'] ? '¡Lección completada!' : 'Lección repetida' }}</h2>
            <p>{{ $r['nuevo'] ? "Ganaste +{$r['puntos']} XP" : 'Ya la habías completado: no suma XP otra vez.' }}</p>
            <x-boton :href="route('modulo.mapa', $leccion->modulo_id)">Volver al mapa</x-boton>
        </div></div>
    @else
        <div id="juego"></div>
        <form id="envio" method="POST" action="{{ route('leccion.responder', $leccion) }}">@csrf</form>
        <script>window.JUEGO = @json($juego);</script>
        <script src="{{ asset('js/juegos.js') }}"></script>
    @endif
</div>
@endsection
