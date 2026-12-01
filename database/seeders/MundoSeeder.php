<?php

namespace Database\Seeders;

use App\Models\Leccion;
use App\Models\Modulo;
use Illuminate\Database\Seeder;

class MundoSeeder extends Seeder
{
    public function run(): void
    {
        $mods = [
            ['educativo', 'Módulo educativo', 'Fundamentos del cuidado ambiental', '🎓', '#1aa57a', true],
            ['residuos', 'Clasificación de residuos', 'Aprende a separar y reciclar', '♻️', '#2f8fb5', false],
            ['recursos', 'Recursos naturales', 'Agua, suelo, bosques y energía', '💧', '#d9962b', false],
            ['clima', 'Cambio climático', 'Causas, efectos y soluciones', '🌡️', '#d85a4a', false],
        ];
        foreach ($mods as $i => [$slug, $nombre, $descripcion, $icono, $color, $disponible]) {
            $m[$slug] = Modulo::updateOrCreate(['slug' => $slug],
                compact('nombre', 'descripcion', 'icono', 'color', 'disponible') + ['orden' => $i + 1]);
        }

        $nombres = [1 => 'Básico', 2 => 'Intermedio', 3 => 'Avanzado'];
        $lecciones = [
            ['Fundamentos del medio ambiente', 1, 1, 'quiz', null, [
                ['¿Qué idea resume mejor el cuidado ambiental?', ['Todo en la naturaleza está conectado', 'Solo importan los animales', 'Los recursos son ilimitados'], 0],
                ['¿Qué porcentaje de la Tierra está cubierto por agua?', ['30%', '71%', '50%'], 1],
                ['¿Qué es parte del medio ambiente?', ['Solo los bosques', 'Solo las ciudades', 'Aire, agua, suelo y ciudades'], 2]]],
            ['Ecosistemas y biodiversidad', 1, 2, 'memoria',
                [['🌲', 'Bosque'], ['🐠', 'Océano'], ['🏜️', 'Desierto'], ['🧊', 'Polo'], ['🌾', 'Pradera'], ['🐊', 'Humedal']], null],
            ['Une los conceptos', 1, 3, 'parejas', [
                ['Ecosistema', 'Seres vivos y su entorno'], ['Biodiversidad', 'Variedad de vida'],
                ['Reciclaje', 'Dar nueva vida a los materiales'], ['Deforestación', 'Tala masiva de bosques']], null],
            ['Impacto humano en la naturaleza', 2, 4, 'quiz', null, [
                ['¿Cuál es una causa del cambio climático?', ['Emisiones de gases de efecto invernadero', 'La luna llena', 'Las mareas'], 0],
                ['¿Qué hábito reduce residuos?', ['Usar y desechar', 'Reutilizar y reciclar', 'Quemar basura'], 1],
                ['La deforestación afecta principalmente...', ['La biodiversidad y el clima', 'Solo el paisaje', 'Nada importante'], 0]]],
            ['Verdadero o falso', 2, 5, 'quiz', null, [
                ['El 71% de la Tierra está cubierto por agua.', ['Verdadero', 'Falso'], 0],
                ['Los recursos naturales son ilimitados.', ['Verdadero', 'Falso'], 1],
                ['Reciclar ayuda a reducir los residuos.', ['Verdadero', 'Falso'], 0],
                ['Las pilas se botan en la basura común.', ['Verdadero', 'Falso'], 1]]],
            ['Natural o humano', 2, 6, 'clasificar', ['categorias' => ['Natural', 'Humano'], 'items' => [
                ['🌳 Bosque', 0], ['🏭 Fábrica', 1], ['🌊 Río', 0], ['🚗 Carro', 1], ['⛰️ Montaña', 0], ['🗑️ Basurero', 1]]], null],
            ['Sostenibilidad y soluciones', 3, 7, 'ordenar', ['Rechazar', 'Reducir', 'Reutilizar', 'Reciclar'], null],
            ['Biodiversidad avanzada', 3, 8, 'clasificar', ['categorias' => ['Flora', 'Fauna'], 'items' => [
                ['🌺 Orquídea', 0], ['🐆 Jaguar', 1], ['🌳 Ceiba', 0], ['🐦 Colibrí', 1], ['🌿 Frailejón', 0], ['🐬 Delfín rosado', 1]]], null],
            ['Ciclos biogeoquímicos', 3, 9, 'ordenar', ['Evaporación', 'Condensación', 'Precipitación', 'Infiltración'], null],
        ];
        foreach ($lecciones as [$titulo, $nivelNum, $orden, $tipo, $contenido, $preguntas]) {
            $l = Leccion::updateOrCreate(['titulo' => $titulo], [
                'modulo_id' => $m['educativo']->id, 'nivel_num' => $nivelNum, 'nivel' => $nombres[$nivelNum],
                'orden' => $orden, 'tipo' => $tipo, 'contenido' => $contenido,
            ]);
            if ($preguntas && $l->preguntas()->doesntExist()) {
                foreach ($preguntas as [$texto, $opciones, $correcta]) {
                    $l->preguntas()->create(compact('texto', 'opciones', 'correcta'));
                }
            }
        }
    }
}
