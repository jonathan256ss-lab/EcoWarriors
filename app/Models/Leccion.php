<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Leccion extends Model
{
    protected $table = 'lecciones';
    public $timestamps = false;
    protected $fillable = ['titulo', 'nivel', 'nivel_num', 'orden', 'tipo', 'contenido', 'modulo_id'];
    protected $casts = ['contenido' => 'array'];

    public function preguntas(): HasMany
    {
        return $this->hasMany(Pregunta::class);
    }

    public function modulo(): BelongsTo
    {
        return $this->belongsTo(Modulo::class);
    }

    // Tipos: quiz | memoria | parejas | clasificar | ordenar
    public function getIconoAttribute(): string
    {
        return ['quiz' => '❓', 'memoria' => '🃏', 'parejas' => '🧩', 'clasificar' => '🗂️', 'ordenar' => '🔢'][$this->tipo] ?? '🌍';
    }

    // Cuántos aciertos vale la lección (según su tipo).
    public function totalItems(): int
    {
        return match ($this->tipo) {
            'quiz' => $this->preguntas()->count(),
            'clasificar' => count($this->contenido['items'] ?? []),
            default => count($this->contenido ?? []),
        };
    }

    public function getMaxPuntosAttribute(): int
    {
        return $this->totalItems() * config('ecowarriors.puntos_correcta');
    }
}
