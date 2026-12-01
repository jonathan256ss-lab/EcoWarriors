@extends('layouts.base')
@section('titulo', 'Registro')
@section('contenido')
<main class="split">
    <aside class="lado"><b class="logo"><x-logo :tam="40" /> ECOWARRIORS</b>
        <h1>Únete a la <em>revolución</em> verde.</h1>
        <p>Aprende sobre medioambiente, completa módulos interactivos y suma puntos protegiendo el planeta.</p>
    </aside>
    <section class="centro">
        <form class="tarjeta" method="POST" action="{{ route('registro') }}">
            @csrf
            <a class="v" href="{{ route('landing') }}">← Volver al inicio</a>
            <h2>Crea tu cuenta</h2>
            @foreach ($errors->all() as $error)<x-alerta>{{ $error }}</x-alerta>@endforeach
            <label for="n">Nombre completo</label>
            <input id="n" type="text" name="name" value="{{ old('name') }}" placeholder="Ana García López" required>
            <label for="c">Correo electrónico</label>
            <input id="c" type="email" name="email" value="{{ old('email') }}" placeholder="ana@ecowarriors.org" required>
            <div class="dos">
                <div><label for="p">Contraseña</label><input id="p" type="password" name="password" required></div>
                <div><label for="p2">Confirmar</label><input id="p2" type="password" name="password_confirmation" required></div>
            </div>
            <label><input type="checkbox" name="terminos" value="1"> Acepto los términos de uso y la política de privacidad</label>
            <x-boton>Unirme ahora</x-boton>
            <p class="pie">¿Ya tienes cuenta? <a href="{{ route('login') }}">Inicia sesión</a></p>
        </form>
    </section>
</main>
@endsection
