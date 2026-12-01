<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\ExpedicionController;
use App\Http\Controllers\InicioController;
use App\Http\Controllers\LandingController;
use App\Http\Controllers\LeccionController;
use App\Http\Controllers\ModuloController;
use App\Http\Controllers\PerfilController;
use App\Http\Controllers\RecuperarController;
use App\Http\Controllers\RetoController;
use Illuminate\Support\Facades\Route;

Route::get('/', LandingController::class)->name('landing');

Route::middleware('guest')->group(function () {
    Route::controller(AuthController::class)->group(function () {
        Route::get('/registro', 'formRegistro')->name('registro');
        Route::post('/registro', 'registrar');
        Route::get('/login', 'formLogin')->name('login');
        Route::post('/login', 'entrar');
    });
    // Nombres password.* porque Laravel los usa al armar el enlace del correo.
    Route::controller(RecuperarController::class)->group(function () {
        Route::get('/olvide', 'formOlvide')->name('password.request');
        Route::post('/olvide', 'enviar')->name('password.email');
        Route::get('/restablecer/{token}', 'formRestablecer')->name('password.reset');
        Route::post('/restablecer', 'guardar')->name('password.update');
    });
});

Route::middleware('auth')->group(function () {
    Route::post('/salir', [AuthController::class, 'salir'])->name('salir');
    Route::get('/inicio', InicioController::class)->name('inicio');
    Route::get('/expedicion', ExpedicionController::class)->name('expedicion');
    Route::get('/modulo', fn () => redirect()->route('inicio'))->name('modulo');
    Route::get('/modulo/{modulo}', [ModuloController::class, 'mapa'])->name('modulo.mapa');
    Route::get('/lecciones/{leccion}', [LeccionController::class, 'show'])->name('leccion.show');
    Route::post('/lecciones/{leccion}', [LeccionController::class, 'responder'])->name('leccion.responder');
    Route::post('/reto', RetoController::class)->name('reto');

    Route::get('/perfil', [PerfilController::class, 'show'])->name('perfil');
    Route::post('/perfil/nombre', [PerfilController::class, 'nombre'])->name('perfil.nombre');
    Route::post('/perfil/clave', [PerfilController::class, 'clave'])->name('perfil.clave');
    Route::post('/perfil/preferencias', [PerfilController::class, 'preferencias'])->name('perfil.preferencias');
    Route::post('/perfil/eliminar', [PerfilController::class, 'eliminar'])->name('perfil.eliminar');
});
