<?php

namespace App\Http\Controllers;

use App\Models\Modulo;

class ExpedicionController extends Controller
{
    // "Expedición" lleva directo al mapa del módulo disponible.
    public function __invoke()
    {
        $modulo = Modulo::where('disponible', true)->orderBy('orden')->first();
        return $modulo ? redirect()->route('modulo.mapa', $modulo) : redirect()->route('inicio');
    }
}
