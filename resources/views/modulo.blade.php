@extends('layouts.base')
@section('titulo', 'Módulos')
@section('contenido')
<main class="app">
    <x-barra-superior :usuario="$usuario" />
    <h2 class="h-mod">Elige tu módulo</h2>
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
</main>
<x-navegacion activo="expedicion" />
@endsection
