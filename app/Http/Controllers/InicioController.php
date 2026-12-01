<?php

namespace App\Http\Controllers;

use App\Models\Modulo;

class InicioController extends Controller
{
    // El inicio muestra los 4 módulos (solo el primero está disponible).
    public function __invoke()
    {
        $usuario = request()->user();
        $usuario->tocarRacha();
        $hechas = $usuario->lecciones()->pluck('lecciones.id');
        $modulos = Modulo::orderBy('orden')->withCount('lecciones')->get()->each(
            fn ($m) => $m->hechas = $m->lecciones()->whereIn('id', $hechas)->count()
        );
        return view('inicio', compact('usuario', 'modulos'));
    }
}
