@extends('layouts.base')
@section('titulo', 'Expedición')
@section('contenido')
<main class="app">
    <x-barra-superior :usuario="$usuario" />
    <div class="mapa">
        @foreach ($lecciones->groupBy('nivel') as $nivel => $grupo)
            <div class="pilla">🌱 Nivel {{ $loop->iteration }} — {{ $nivel }}</div>
            @foreach ($grupo as $l)
                <a class="nodo {{ $l->hecha ? 'hecha' : ($l->actual ? 'act' : ($l->abierta ? '' : 'bloq')) }}" href="{{ route('leccion.show', $l) }}">
                    <span class="circ">{{ $l->hecha ? '✅' : ($l->abierta ? ($l->tipo === 'parejas' ? '🧩' : '🌍') : '🔒') }}</span>
                    @if ($l->actual)<span class="empieza">¡Empieza aquí!</span>@endif
                    <span>{{ $l->titulo }}</span>
                </a>
            @endforeach
        @endforeach
    </div>
</main>
<x-navegacion activo="expedicion" />
@endsection
