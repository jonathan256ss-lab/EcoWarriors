@extends('layouts.base')
@section('titulo', 'Iniciar sesión')
@section('contenido')
<main class="split">
    <aside class="lado"><b class="logo"><x-logo :tam="40" /> ECOWARRIORS</b><h1>Tu expedición <em>continúa.</em></h1></aside>
    <section class="centro">
        <form class="tarjeta" method="POST" action="{{ route('login') }}">
            @csrf
            <a class="v" href="{{ route('landing') }}">← Volver al inicio</a>
            <h2>Iniciar sesión</h2>
            @if (session('estado'))<div class="ok-msg">{{ session('estado') }}</div>@endif
            @foreach ($errors->all() as $error)<x-alerta>{{ $error }}</x-alerta>@endforeach
            <label for="c">Correo electrónico</label>
            <input id="c" type="email" name="email" value="{{ old('email') }}" required>
            <label for="p">Contraseña</label>
            <input id="p" type="password" name="password" required>
            <x-boton>Entrar</x-boton>
            <p class="pie"><a href="{{ route('password.request') }}">¿Olvidaste tu contraseña?</a></p>
            <p class="pie">¿Eres nuevo? <a href="{{ route('registro') }}">Crea tu cuenta</a></p>
        </form>
    </section>
</main>
@endsection
