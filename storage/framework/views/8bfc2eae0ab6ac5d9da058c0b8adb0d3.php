<?php $__env->startSection('titulo', 'Inicio'); ?>
<?php $__env->startSection('contenido'); ?>
<main class="app">
    <?php if (isset($component)) { $__componentOriginalee03dfd11aeeec9b9995b33f172bbc7c = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalee03dfd11aeeec9b9995b33f172bbc7c = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.barra-superior','data' => ['usuario' => $usuario]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('barra-superior'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['usuario' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalee03dfd11aeeec9b9995b33f172bbc7c)): ?>
<?php $attributes = $__attributesOriginalee03dfd11aeeec9b9995b33f172bbc7c; ?>
<?php unset($__attributesOriginalee03dfd11aeeec9b9995b33f172bbc7c); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalee03dfd11aeeec9b9995b33f172bbc7c)): ?>
<?php $component = $__componentOriginalee03dfd11aeeec9b9995b33f172bbc7c; ?>
<?php unset($__componentOriginalee03dfd11aeeec9b9995b33f172bbc7c); ?>
<?php endif; ?>
    <div class="inicio-grid">
        <section class="bienvenida">
            <div style="flex:1">
                <small>Tu expedición continúa</small>
                <h2>Hola, <?php echo e(Str::before($usuario->name, ' ')); ?></h2>
                <small>Completa una misión y mantén vivo tu progreso.</small>
                <?php if (isset($component)) { $__componentOriginald67b3bb1f352ceedb352b97bd93ca6b9 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginald67b3bb1f352ceedb352b97bd93ca6b9 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.barra-xp','data' => ['usuario' => $usuario]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('barra-xp'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['usuario' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginald67b3bb1f352ceedb352b97bd93ca6b9)): ?>
<?php $attributes = $__attributesOriginald67b3bb1f352ceedb352b97bd93ca6b9; ?>
<?php unset($__attributesOriginald67b3bb1f352ceedb352b97bd93ca6b9); ?>
<?php endif; ?>
<?php if (isset($__componentOriginald67b3bb1f352ceedb352b97bd93ca6b9)): ?>
<?php $component = $__componentOriginald67b3bb1f352ceedb352b97bd93ca6b9; ?>
<?php unset($__componentOriginald67b3bb1f352ceedb352b97bd93ca6b9); ?>
<?php endif; ?>
            </div>
            <div class="nivel"><div><?php echo e($usuario->nivel); ?><br><small>NIVEL</small></div></div>
        </section>
        <section class="reto" data-reto role="button" tabindex="0">
            <span style="font-size:32px">🗑️</span>
            <div><b>Atrapa y Clasifica</b><small>Clasifica residuos · 60 segundos · +<?php echo e(config('ecowarriors.reto_xp')); ?> XP si ganas</small></div>
            <span class="btn">¡JUGAR!</span>
        </section>
    </div>
    <h2 class="h-mod">Elige tu módulo</h2>
    <div class="mods">
        <?php $__currentLoopData = $modulos; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $m): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <?php $libre = $m->disponible; ?>
            <a class="mod <?php echo e($libre ? '' : 'prox'); ?>" style="--c: <?php echo e($m->color); ?>" href="<?php echo e($libre ? route('modulo.mapa', $m) : '#'); ?>">
                <span class="mod-i"><?php echo e($m->icono); ?></span>
                <div>
                    <b><?php echo e($m->nombre); ?></b>
                    <small><?php echo e($m->descripcion); ?></small>
                    <?php if($libre): ?>
                        <div class="barra"><i style="width: <?php echo e($m->lecciones_count ? round($m->hechas / $m->lecciones_count * 100) : 0); ?>%"></i></div>
                        <small><?php echo e($m->hechas); ?>/<?php echo e($m->lecciones_count); ?> lecciones · 3 niveles</small>
                    <?php else: ?>
                        <span class="prox-b">🔒 Próximamente disponible</span>
                    <?php endif; ?>
                </div>
            </a>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
    </div>
</main>
<?php if (isset($component)) { $__componentOriginal6ce33471f5d7ced7faa1556e26391384 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal6ce33471f5d7ced7faa1556e26391384 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.navegacion','data' => ['activo' => 'inicio']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('navegacion'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['activo' => 'inicio']); ?>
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

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\EcoWarriors\resources\views/inicio.blade.php ENDPATH**/ ?>