<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable; // necesario para enviar el correo de recuperación

class User extends Authenticatable
{
    use Notifiable;

    protected $fillable = ['name', 'email', 'password', 'xp', 'preferencias'];
    protected $hidden = ['password', 'remember_token'];

    protected function casts(): array
    {
        return [
            'password' => 'hashed',
            'preferencias' => 'array',
            'ultima_actividad' => 'date',
            'reto_fecha' => 'date',
        ];
    }

    public function lecciones(): BelongsToMany
    {
        return $this->belongsToMany(Leccion::class, 'progreso')->withPivot('puntos');
    }

    public function getNivelAttribute(): int
    {
        return intdiv($this->xp, config('ecowarriors.xp_por_nivel')) + 1;
    }

    public function getXpNivelAttribute(): int
    {
        return $this->xp % config('ecowarriors.xp_por_nivel');
    }

    public function puedeAbrir(Leccion $leccion): bool
    {
        return $leccion->orden === 1
            || $this->lecciones()->where('modulo_id', $leccion->modulo_id)->where('orden', $leccion->orden - 1)->exists();
    }

    // Lee una preferencia guardada (JSON) con valor por defecto.
    public function pref(string $clave, mixed $defecto = null): mixed
    {
        return ($this->preferencias ?? [])[$clave] ?? $defecto;
    }

    // Racha: suma un día si entró ayer, la reinicia si faltó, y no cambia si ya entró hoy.
    public function tocarRacha(): void
    {
        $ultima = $this->ultima_actividad;
        if ($ultima?->isToday()) return;
        $this->racha = $ultima?->isYesterday() ? $this->racha + 1 : 1;
        $this->ultima_actividad = today();
        $this->save();
    }
}
