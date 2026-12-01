<?php

namespace App\Http\Controllers;

use App\Models\Leccion;
use Illuminate\Http\Request;

class LeccionController extends Controller
{
    public function show(Leccion $leccion)
    {
        if (! auth()->user()->puedeAbrir($leccion)) {
            return redirect()->route('modulo.mapa', $leccion->modulo_id);
        }
        return view('leccion', ['leccion' => $leccion->load('preguntas')]);
    }

    public function responder(Request $request, Leccion $leccion)
    {
        $usuario = $request->user();
        abort_unless($usuario->puedeAbrir($leccion), 403);
        $ok = config('ecowarriors.puntos_correcta');
        $mal = config('ecowarriors.puntos_incorrecta');

        if ($leccion->tipo === 'quiz') {
            $request->validate(['r' => 'required|array']);
            $preguntas = $leccion->preguntas;
            $total = $preguntas->count();
            $aciertos = $preguntas->filter(fn ($p) => (int) $request->input("r.$p->id", -1) === $p->correcta)->count();
            $puntos = max(0, $aciertos * $ok - ($total - $aciertos) * $mal);
        } else { // minijuegos: el navegador manda cuántos errores hubo
            $errores = $request->validate(['errores' => 'required|integer|min:0|max:100'])['errores'];
            $aciertos = $total = $leccion->totalItems();
            $puntos = max(0, $total * $ok - $errores * $mal);
        }

        $nuevo = ! $usuario->lecciones()->whereKey($leccion->id)->exists();
        if ($nuevo) {
            $usuario->lecciones()->attach($leccion->id, ['puntos' => $puntos]);
            $usuario->increment('xp', $puntos);
        }
        return back()->with('resultado', compact('aciertos', 'total', 'puntos', 'nuevo'));
    }
}
