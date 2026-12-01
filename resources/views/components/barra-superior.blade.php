@props(['usuario'])
<header class="barra-sup">
    <x-logo :tam="40" />
    <div class="tit"><b>ECOWARRIORS</b><small>Centro de expedición</small></div>
    @if ($usuario->pref('racha', true))
        <span class="chip rac">🔥 {{ $usuario->racha }} {{ $usuario->racha === 1 ? 'día' : 'días' }}</span>
    @endif
    <span class="chip en"><small>ENERGÍA</small>{{ $usuario->xp }} XP</span>
    <a class="avatar" href="{{ route('perfil') }}" title="Mi perfil">{{ mb_strtoupper(mb_substr($usuario->name, 0, 1)) }}</a>
</header>
