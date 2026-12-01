<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Leccion;
use Illuminate\Http\JsonResponse;

class LeccionApiController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json(Leccion::orderBy('orden')->withCount('preguntas')->get());
    }

    public function show(Leccion $leccion): JsonResponse
    {
        return response()->json($leccion->load('preguntas')); // 'correcta' está oculta en el modelo
    }
}
