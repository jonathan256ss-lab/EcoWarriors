<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('modulos', function (Blueprint $t) {
            $t->id();
            $t->string('slug')->unique();
            $t->string('nombre');
            $t->string('descripcion');
            $t->string('icono');
            $t->string('color');
            $t->boolean('disponible')->default(false); // false = "Próximamente"
            $t->unsignedTinyInteger('orden');
        });
        Schema::table('lecciones', function (Blueprint $t) {
            $t->foreignId('modulo_id')->nullable()->constrained('modulos')->nullOnDelete();
            $t->unsignedTinyInteger('nivel_num')->default(1); // cada módulo tiene 3 niveles
        });
    }

    public function down(): void
    {
        Schema::table('lecciones', function (Blueprint $t) {
            $t->dropConstrainedForeignId('modulo_id');
            $t->dropColumn('nivel_num');
        });
        Schema::dropIfExists('modulos');
    }
};
