<?php

namespace App\Http\Controllers;

use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class RetoController extends Controller
{
    // Recibe el puntaje del juego "Atrapa y Clasifica". El XP se da una vez al día.
    public function __invoke(Request $request): JsonResponse
    {
        $datos = $request->validate(['puntaje' => 'required|integer|min:-1000|max:400']);
        $usuario = $request->user();
        $gano = $datos['puntaje'] >= config('ecowarriors.reto_meta');
        $ya = (bool) $usuario->reto_fecha?->isToday();
        $xp = 0;

        if ($gano && ! $ya) {
            $xp = config('ecowarriors.reto_xp');
            $usuario->increment('xp', $xp);
            $usuario->forceFill(['reto_fecha' => today()])->save();
        }
        return response()->json(['gano' => $gano, 'ya' => $ya, 'xp' => $xp]);
    }
}
