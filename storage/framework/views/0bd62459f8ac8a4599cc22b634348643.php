<?php $__env->startSection('titulo', $modulo->nombre); ?>
<?php $__env->startSection('contenido'); ?>
<?php
    $zonas = [
        1 => ['🌱 Nivel 1 — Semilla', ['🌳', '🦋', '🌼', '🐝']],
        2 => ['🌿 Nivel 2 — Bosque', ['🌲', '🍄', '🦌', '🐿️']],
        3 => ['🌊 Nivel 3 — Océano', ['🌊', '🐠', '🐋', '🐢']],
    ];
?>
<div class="mundo">
    <header class="mundo-top">
        <a href="<?php echo e(route('inicio')); ?>">←</a>
        <div><b><?php echo e($modulo->icono); ?> <?php echo e($modulo->nombre); ?></b><small><?php echo e($hechas); ?>/<?php echo e($total); ?> lecciones · 3 niveles</small></div>
        <span class="chip en"><small>ENERGÍA</small><?php echo e($usuario->xp); ?> XP</span>
    </header>
    <?php if ($__env->exists('briefing.' . $modulo->slug)) echo $__env->make('briefing.' . $modulo->slug, array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
    <div class="mundo-zonas">
        <?php $__currentLoopData = $niveles; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $n => $lecs): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <section class="zona z<?php echo e($n); ?>">
                <?php if($n === 1): ?><div class="nubes"><i style="top:30px">☁️</i><i style="top:230px;animation-delay:-10s">☁️</i></div><?php endif; ?>
                <div class="deco"><?php $__currentLoopData = $zonas[$n][1]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $e): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><i><?php echo e($e); ?></i><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div>
                <h3 class="zona-t"><?php echo e($zonas[$n][0]); ?></h3>
                <?php $__currentLoopData = $lecs; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $l): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <a class="nodo <?php echo e($l->hecha ? 'hecha' : ($l->actual ? 'act' : ($l->abierta ? '' : 'bloq'))); ?>" href="<?php echo e(route('leccion.show', $l)); ?>">
                        <span class="circ"><?php echo e($l->hecha ? '✅' : ($l->abierta ? $l->icono : '🔒')); ?></span>
                        <?php if($l->actual): ?><span class="empieza">¡Empieza aquí!</span><?php endif; ?>
                        <span><?php echo e($l->titulo); ?></span>
                    </a>
                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            </section>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
    </div>
</div>
<?php if (isset($component)) { $__componentOriginal6ce33471f5d7ced7faa1556e26391384 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal6ce33471f5d7ced7faa1556e26391384 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.navegacion','data' => ['activo' => 'expedicion']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('navegacion'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['activo' => 'expedicion']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal6ce33471f5d7ced7faa1556e26391384)): ?>
<?php $attributes = $__attributesOriginal6ce33471f5d7ced7faa1556e26391384; ?>
<?php unset($__attributesOriginal6ce33471f5d7ced7faa1556e26391384); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal6ce33471f5d7ced7faa1556e26391384)): ?>
<?php $component = $__componentOriginal6ce33471f5d7ced7faa1556e26391384; ?>
<?php unset($__componentOriginal6ce33471f5d7ced7faa1556e26391384); ?>
<?php endif; ?>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\EcoWarriors\resources\views/mapa.blade.php ENDPATH**/ ?>