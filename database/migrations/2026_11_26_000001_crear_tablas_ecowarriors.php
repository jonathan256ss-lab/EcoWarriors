<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', fn (Blueprint $t) => $t->unsignedInteger('xp')->default(0));

        Schema::create('lecciones', function (Blueprint $t) {
            $t->id();
            $t->string('titulo');
            $t->string('nivel');
            $t->unsignedTinyInteger('orden');
        });
        Schema::create('preguntas', function (Blueprint $t) {
            $t->id();
            $t->foreignId('leccion_id')->constrained('lecciones')->cascadeOnDelete();
            $t->string('texto');
            $t->json('opciones');
            $t->unsignedTinyInteger('correcta');
        });
        Schema::create('progreso', function (Blueprint $t) {
            $t->foreignId('user_id')->constrained()->cascadeOnDelete();
            $t->foreignId('leccion_id')->constrained('lecciones')->cascadeOnDelete();
            $t->unsignedInteger('puntos');
            $t->primary(['user_id', 'leccion_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('progreso');
        Schema::dropIfExists('preguntas');
        Schema::dropIfExists('lecciones');
        Schema::table('users', fn (Blueprint $t) => $t->dropColumn('xp'));
    }
};
