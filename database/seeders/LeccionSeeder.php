<?php

namespace Database\Seeders;

use App\Models\Leccion;
use Illuminate\Database\Seeder;

class LeccionSeeder extends Seeder
{
    public function run(): void
    {
        $datos = [
            ['Fundamentos del medio ambiente', 'Básico', [
                ['¿Qué idea resume mejor el cuidado ambiental?', ['Todo en la naturaleza está conectado', 'Solo importan los animales', 'Los recursos son ilimitados'], 0],
                ['¿Qué porcentaje de la superficie terrestre está cubierto por agua?', ['30%', '71%', '50%'], 1],
                ['¿Qué es parte del medio ambiente?', ['Solo los bosques', 'Solo las ciudades', 'El aire, el agua, el suelo y las ciudades'], 2]]],
            ['Ecosistemas y biodiversidad', 'Básico', [
                ['¿Qué es un ecosistema?', ['Un zoológico', 'Seres vivos y su entorno interactuando', 'Un tipo de basura'], 1],
                ['La biodiversidad es...', ['La variedad de vida en el planeta', 'Un solo tipo de planta', 'Un material reciclable'], 0],
                ['¿Qué pasa si desaparece una especie clave?', ['Nada', 'Se afecta todo el ecosistema', 'Aumenta el agua'], 1]]],
            ['Impacto humano en la naturaleza', 'Intermedio', [
                ['¿Cuál es una causa del cambio climático?', ['Emisiones de gases de efecto invernadero', 'La luna llena', 'Las mareas'], 0],
                ['¿Qué hábito reduce residuos?', ['Usar y desechar', 'Reutilizar y reciclar', 'Quemar basura'], 1],
                ['La deforestación afecta principalmente...', ['La biodiversidad y el clima', 'Solo el paisaje', 'Nada importante'], 0]]],
        ];
        foreach ($datos as $i => [$titulo, $nivel, $preguntas]) {
            $leccion = Leccion::create(['titulo' => $titulo, 'nivel' => $nivel, 'orden' => $i + 1]);
            foreach ($preguntas as [$texto, $opciones, $correcta]) {
                $leccion->preguntas()->create(compact('texto', 'opciones', 'correcta'));
            }
        }
    }
}
