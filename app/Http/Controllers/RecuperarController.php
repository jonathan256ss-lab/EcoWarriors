<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Auth\Events\PasswordReset;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;

class RecuperarController extends Controller
{
    public function formOlvide()
    {
        return view('auth.olvide');
    }

    public function enviar(Request $request)
    {
        $request->validate(['email' => 'required|email']);
        $estado = Password::sendResetLink($request->only('email'));
        return $estado === Password::RESET_LINK_SENT
            ? back()->with('estado', 'Te enviamos el enlace para restablecer tu contraseña.')
            : back()->withErrors(['email' => 'No pudimos enviar el enlace. Revisa el correo o intenta más tarde.']);
    }

    public function formRestablecer(Request $request, string $token)
    {
        return view('auth.restablecer', ['token' => $token, 'email' => $request->query('email')]);
    }

    public function guardar(Request $request)
    {
        $datos = $request->validate([
            'token' => 'required', 'email' => 'required|email', 'password' => 'required|min:8|confirmed',
        ]);
        $estado = Password::reset($datos, function (User $usuario, string $clave) {
            $usuario->forceFill(['password' => $clave, 'remember_token' => Str::random(60)])->save();
            event(new PasswordReset($usuario));
        });
        return $estado === Password::PASSWORD_RESET
            ? redirect()->route('login')->with('estado', 'Contraseña restablecida. Ya puedes iniciar sesión.')
            : back()->withErrors(['email' => 'El enlace no es válido o ya venció.']);
    }
}
