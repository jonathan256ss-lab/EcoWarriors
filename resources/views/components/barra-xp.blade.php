@props(['usuario'])
<div class="barra"><i style="width: {{ $usuario->xp_nivel }}%"></i></div>
<small>{{ $usuario->xp_nivel }}/{{ config('ecowarriors.xp_por_nivel') }} XP</small>
