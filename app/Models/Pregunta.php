<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Pregunta extends Model
{
    public $timestamps = false;
    protected $fillable = ['leccion_id', 'texto', 'opciones', 'correcta'];
    protected $hidden = ['correcta']; // nunca se envía la respuesta correcta en JSON
    protected $casts = ['opciones' => 'array'];
}
