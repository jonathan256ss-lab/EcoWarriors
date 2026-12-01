@props(['nombre', 'titulo', 'activo' => false])
<div class="pref">
    <div><b>{{ $titulo }}</b><small>{{ $activo ? 'Activado' : 'Desactivado' }}</small></div>
    <label class="sw"><input type="checkbox" name="{{ $nombre }}" value="1" @checked($activo)><i></i></label>
</div>
