<?php

use App\Http\Controllers\Api\LeccionApiController;
use Illuminate\Support\Facades\Route;

// Se sirven bajo /api (php artisan install:api crea este archivo).
Route::get('/lecciones', [LeccionApiController::class, 'index']);
Route::get('/lecciones/{leccion}', [LeccionApiController::class, 'show']);
