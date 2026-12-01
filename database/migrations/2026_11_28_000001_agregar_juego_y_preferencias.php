<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $t) {
            $t->json('preferencias')->nullable();
            $t->unsignedInteger('racha')->default(0);
            $t->date('ultima_actividad')->nullable();
            $t->date('reto_fecha')->nullable();
        });
        Schema::table('lecciones', function (Blueprint $t) {
            $t->string('tipo')->default('quiz');   // quiz | parejas
            $t->json('contenido')->nullable();     // datos del minijuego
        });
    }

    public function down(): void
    {
        Schema::table('users', fn (Blueprint $t) => $t->dropColumn(['preferencias', 'racha', 'ultima_actividad', 'reto_fecha']));
        Schema::table('lecciones', fn (Blueprint $t) => $t->dropColumn(['tipo', 'contenido']));
    }
};
