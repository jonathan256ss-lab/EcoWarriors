@extends('layouts.base')
@section('titulo', 'Recuperar contraseña')
@section('contenido')
<main class="split">
    <aside class="lado"><b class="logo">ECOWARRIORS</b><h1>Recupera tu <em>acceso.</em></h1></aside>
    <section class="centro">
        <form class="tarjeta" method="POST" action="{{ route('password.email') }}">
            @csrf
            <a class="v" href="{{ route('login') }}">← Volver a iniciar sesión</a>
            <h2>¿Olvidaste tu contraseña?</h2>
            <p>Escribe tu correo y te enviaremos un enlace para crear una nueva.</p>
            @if (session('estado'))<div class="ok-msg">{{ session('estado') }}</div>@endif
            @foreach ($errors->all() as $error)<x-alerta>{{ $error }}</x-alerta>@endforeach
            <label for="c">Correo electrónico</label>
            <input id="c" type="email" name="email" value="{{ old('email') }}" required>
            <x-boton>Enviar enlace</x-boton>
        </form>
    </section>
</main>
@endsection
