<?php
    $temas = [
        ['🌍', 'Medio ambiente', 'Incluye los elementos naturales y humanos que rodean a los seres vivos.',
         'El aire, el agua, el suelo, las ciudades y nuestras actividades forman parte del ambiente.',
         '71%', 'de la superficie terrestre está cubierta por agua',
         'Observa tu entorno como un sistema: cada especie, recurso y acción influye en los demás.'],
        ['🕸️', 'Ecosistemas', 'Es un conjunto de seres vivos que interactúan entre sí y con su entorno físico.',
         'Un bosque, un río o un humedal son ecosistemas: si cambia una parte, cambia el resto.',
         '8,7 M', 'de especies se estima que habitan la Tierra',
         'Protege los hábitats: cuidar un solo rincón ayuda a toda la cadena de vida.'],
        ['♻️', 'Sostenibilidad', 'Es usar los recursos de hoy sin quitárselos a las futuras generaciones.',
         'Reducir, reutilizar y reciclar son hábitos sostenibles que puedes empezar hoy.',
         '3R', 'Reducir, reutilizar y reciclar, en ese orden',
         'Antes de reciclar, pregúntate si puedes reducir o reutilizar.'],
    ];
?>
<div class="bf-wrap">
<details class="bf" open>
    <summary>
        <div><small>BRIEFING ESENCIAL</small><h2>Lo principal que debes saber</h2>
            <p>Comprender cómo se conectan los seres vivos, su entorno y nuestras decisiones.</p></div>
        <span class="bf-t">1 min · antes de empezar</span>
    </summary>
    <div class="bf-cuerpo">
        <div class="bf-tabs">
            <?php $__currentLoopData = $temas; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $i => $t): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><button type="button" class="bf-tab <?php echo e($i === 0 ? 'on' : ''); ?>" data-i="<?php echo e($i); ?>"><span><?php echo e($t[0]); ?></span><?php echo e($t[1]); ?></button><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
        </div>
        <?php $__currentLoopData = $temas; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $i => $t): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <div class="bf-panel" data-i="<?php echo e($i); ?>" <?php if($i): ?> hidden <?php endif; ?>>
                <div class="bf-def"><span><?php echo e($t[0]); ?></span><div><b><?php echo e($t[1]); ?></b><p><b><?php echo e($t[2]); ?></b></p><p><small><b>En la práctica:</b> <?php echo e($t[3]); ?></small></p></div></div>
                <div class="bf-dato">
                    <div class="bf-stat"><strong><?php echo e($t[4]); ?></strong><small><?php echo e($t[5]); ?></small></div>
                    <div class="bf-regla"><small>💡 TU REGLA DE ACCIÓN</small><p><?php echo e($t[6]); ?></p></div>
                </div>
            </div>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
        <div class="bf-q">
            <b>❓ ¿Cuál idea resume mejor el cuidado ambiental?</b>
            <button type="button" class="bf-op" data-ok="1">Todo en la naturaleza está conectado</button>
            <button type="button" class="bf-op">Solo importan los animales</button>
            <button type="button" class="bf-op">Los recursos son ilimitados</button>
            <p class="bf-msg"></p>
        </div>
        <div class="bf-sobre"><small>SOBRE ESTE MÓDULO</small><p><?php echo e($modulo->descripcion); ?></p>
            <span class="pill">✅ +<?php echo e(config('ecowarriors.puntos_correcta')); ?> pts por correcta</span>
            <span class="pill" style="background:#fde8e6;color:#a1271b">❌ −<?php echo e(config('ecowarriors.puntos_incorrecta')); ?> pts por incorrecta</span></div>
    </div>
</details>
</div>
<script>
(() => {
    const bf = document.querySelector('.bf'); if (!bf) return;
    bf.querySelectorAll('.bf-tab').forEach(b => b.onclick = () => {
        bf.querySelectorAll('.bf-tab').forEach(x => x.classList.toggle('on', x === b));
        bf.querySelectorAll('.bf-panel').forEach(p => p.hidden = p.dataset.i !== b.dataset.i);
    });
    bf.querySelectorAll('.bf-op').forEach(o => o.onclick = () => {
        const ok = !!o.dataset.ok; bf.querySelectorAll('.bf-op').forEach(x => x.classList.remove('bien', 'mal'));
        o.classList.add(ok ? 'bien' : 'mal');
        bf.querySelector('.bf-msg').textContent = ok ? '¡Exacto! Todo en la naturaleza está conectado.' : 'Casi. Piensa en cómo se relacionan los seres vivos y su entorno.';
    });
})();
</script>
<?php /**PATH C:\EcoWarriors\resources\views/briefing/educativo.blade.php ENDPATH**/ ?>