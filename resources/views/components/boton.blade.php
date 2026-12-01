@props(['href' => null, 'secundario' => false])
@php $clase = 'btn' . ($secundario ? ' sec' : ''); @endphp
@if ($href)
    <a href="{{ $href }}" {{ $attributes->merge(['class' => $clase]) }}>{{ $slot }}</a>
@else
    <button {{ $attributes->merge(['class' => $clase, 'type' => 'submit']) }}>{{ $slot }}</button>
@endif
