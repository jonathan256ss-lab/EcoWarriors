<?php
return [
    'puntos_correcta'   => (int) env('ECO_PTS_CORRECTA', 10),
    'puntos_incorrecta' => (int) env('ECO_PTS_INCORRECTA', 5),
    'xp_por_nivel'      => (int) env('ECO_XP_NIVEL', 100),
    'reto_meta'         => (int) env('ECO_RETO_META', 60),  // puntos para ganar el reto diario
    'reto_xp'           => (int) env('ECO_RETO_XP', 35),    // XP que da el reto una vez al día
];
