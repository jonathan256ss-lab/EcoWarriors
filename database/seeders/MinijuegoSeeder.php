<?php

namespace Database\Seeders;

use App\Models\Leccion;
use Illuminate\Database\Seeder;

class MinijuegoSeeder extends Seeder
{
    public function run(): void
    {
        Leccion::updateOrCreate(['titulo' => 'Une los conceptos'], [
            'nivel' => 'Básico', 'orden' => 4, 'tipo' => 'parejas',
            'contenido' => [
                ['Ecosistema', 'Seres vivos y su entorno'],
                ['Biodiversidad', 'Variedad de vida'],
                ['Reciclaje', 'Dar nueva vida a los materiales'],
                ['Deforestación', 'Tala masiva de bosques'],
            ],
        ]);

        $vf = Leccion::updateOrCreate(['titulo' => 'Verdadero o falso'], [
            'nivel' => 'Intermedio', 'orden' => 5, 'tipo' => 'quiz',
        ]);
        if ($vf->preguntas()->doesntExist()) {
            foreach ([
                ['El 71% de la Tierra está cubierto por agua.', 0],
                ['Los recursos naturales son ilimitados.', 1],
                ['Reciclar ayuda a reducir los residuos.', 0],
                ['Las pilas se botan en la basura común.', 1],
            ] as [$texto, $correcta]) {
                $vf->preguntas()->create(['texto' => $texto, 'opciones' => ['Verdadero', 'Falso'], 'correcta' => $correcta]);
            }
        }
    }
}
