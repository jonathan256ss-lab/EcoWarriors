<?php

namespace App\Http\Controllers;

use App\Models\Leccion;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class PerfilController extends Controller
{
    public function show(Request $request)
    {
        $u = $request->user();
        $hechas = $u->lecciones()->count();
        $total = Leccion::count();

        // Los logros se calculan con el progreso real del usuario.
        $logros = collect([
            ['🌱', 'Primer paso', 'Completaste tu primer módulo', $hechas >= 1],
            ['🧭', 'A mitad de camino', 'Completaste 2 módulos', $hechas >= 2],
            ['🏆', 'Campeón ecológico', 'Completaste 3 módulos', $hechas >= 3],
            ['🎓', 'Erudito verde', 'Completaste el Módulo Educativo', $total > 0 && $hechas >= $total],
            ['⚡', 'Rico en XP', 'Alcanzaste 100 XP', $u->xp >= 100],
            ['⭐', 'Subiste de nivel', 'Llegaste al nivel 2', $u->nivel >= 2],
        ])->map(fn ($l) => ['icono' => $l[0], 'titulo' => $l[1], 'texto' => $l[2], 'ok' => $l[3]]);

        return view('perfil', [
            'usuario' => $u, 'modulos' => $hechas, 'logros' => $logros,
            'tab' => $request->query('tab', 'logros'),
        ]);
    }

    public function nombre(Request $request): RedirectResponse
    {
        $datos = $request->validate(['name' => 'required|string|min:3|max:100']);
        $request->user()->update($datos);
        return redirect()->route('perfil', ['tab' => 'config'])->with('ok', 'Nombre actualizado.');
    }

    public function clave(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'actual' => 'required|current_password',
            'password' => 'required|min:8|confirmed',
        ]);
        $request->user()->update(['password' => $datos['password']]);
        return redirect()->route('perfil', ['tab' => 'config'])->with('ok', 'Contraseña cambiada.');
    }

    public function preferencias(Request $request): RedirectResponse
    {
        $request->validate(['idioma' => 'nullable|in:es,en,pt']);
        $usuario = $request->user();
        $guardadas = $usuario->preferencias ?? [];
        $nuevas = [];
        foreach (['push', 'correos', 'oscuro', 'sonido', 'racha'] as $clave) {
            $nuevas[$clave] = $request->boolean($clave); // casilla sin marcar = false
        }
        $nuevas['idioma'] = $request->input('idioma', $guardadas['idioma'] ?? 'es');
        $usuario->update(['preferencias' => $nuevas]);
        return redirect()->route('perfil', ['tab' => 'config']);
    }

    public function eliminar(Request $request): RedirectResponse
    {
        $request->validate(['actual' => 'required|current_password']);
        $usuario = $request->user();
        Auth::logout();
        $usuario->delete();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('landing');
    }
}
