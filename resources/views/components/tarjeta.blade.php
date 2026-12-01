{{-- Slot con nombre: <x-slot:titulo>. El contenido principal va en $slot. --}}
<section {{ $attributes->merge(['class' => 'brief']) }}>
    @isset($titulo)<header><h3>{{ $titulo }}</h3></header>@endisset
    <div class="in">{{ $slot }}</div>
</section>
