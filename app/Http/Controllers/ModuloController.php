<?php

namespace App\Http\Controllers;

use App\Models\Modulo;
use Illuminate\Http\Request;

class ModuloController extends Controller
{
    // Mundo tipo mapa: breve descripción del módulo y 3 niveles con sus lecciones.
    public function mapa(Request $request, Modulo $modulo)
    {
        if (! $modulo->disponible) return redirect()->route('inicio');
        $usuario = $request->user();
        $hechas = $usuario->lecciones()->pluck('lecciones.id')->all();
        $primera = true;
        $lecciones = $modulo->lecciones()->orderBy('orden')->get()->each(function ($l) use ($hechas, $usuario, &$primera) {
            $l->hecha = in_array($l->id, $hechas);
            $l->abierta = $usuario->puedeAbrir($l);
            $l->actual = $primera && ! $l->hecha && $l->abierta;
            if ($l->actual) $primera = false;
        });
        return view('mapa', ['usuario' => $usuario, 'modulo' => $modulo, 'niveles' => $lecciones->groupBy('nivel_num'),
                             'hechas' => $lecciones->where('hecha', true)->count(), 'total' => $lecciones->count()]);
    }
}
