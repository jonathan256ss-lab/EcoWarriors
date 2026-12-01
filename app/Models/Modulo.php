<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Modulo extends Model
{
    protected $table = 'modulos';
    public $timestamps = false;
    protected $fillable = ['slug', 'nombre', 'descripcion', 'icono', 'color', 'disponible', 'orden'];
    protected $casts = ['disponible' => 'boolean'];

    public function lecciones(): HasMany
    {
        return $this->hasMany(Leccion::class);
    }
}