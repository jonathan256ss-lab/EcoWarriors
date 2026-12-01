@extends('layouts.base')
@section('titulo', 'Nueva contraseña')
@section('contenido')
<main class="split">
    <aside class="lado"><b class="logo">ECOWARRIORS</b><h1>Crea una <em>nueva</em> contraseña.</h1></aside>
    <section class="centro">
        <form class="tarjeta" method="POST" action="{{ route('password.update') }}">
            @csrf
            <input type="hidden" name="token" value="{{ $token }}">
            <h2>Nueva contraseña</h2>
            @foreach ($errors->all() as $error)<x-alerta>{{ $error }}</x-alerta>@endforeach
            <label for="c">Correo electrónico</label>
            <input id="c" type="email" name="email" value="{{ old('email', $email) }}" required>
            <label for="p">Nueva contraseña</label><input id="p" type="password" name="password" required>
            <label for="p2">Confirmar</label><input id="p2" type="password" name="password_confirmation" required>
            <x-boton>Guardar contraseña</x-boton>
        </form>
    </section>
</main>
@endsection
