<?php

namespace App\Http\Controllers;

use App\Models\Leccion;
use App\Models\Modulo;
use App\Models\User;

class LandingController extends Controller
{
    public function __invoke()
    {
        return view('landing', [
            'estudiantes' => User::count(), 'lecciones' => Leccion::count(), 'modulos' => Modulo::count(),
        ]);
    }
}
