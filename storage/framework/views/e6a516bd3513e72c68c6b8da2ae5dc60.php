<?php $__env->startSection('titulo', 'Mi perfil'); ?>
<?php $__env->startSection('contenido'); ?>
<div class="cab-perfil"><div><a href="<?php echo e(route('inicio')); ?>">←</a> <b>Mi Perfil</b></div></div>
<main class="col">
    <section class="ficha">
        <div class="id">
            <div class="avatar"><?php echo e(mb_strtoupper(mb_substr($usuario->name, 0, 1))); ?></div>
            <div><b><?php echo e($usuario->name); ?></b><br><small><?php echo e($usuario->email); ?></small><br>
                <span class="pill">Nivel <?php echo e($usuario->nivel); ?></span> <small>⚡ <?php echo e($usuario->xp); ?> XP</small></div>
        </div>
        <p style="display:flex;justify-content:space-between;margin:12px 0 4px"><small>Nivel <?php echo e($usuario->nivel); ?> → <?php echo e($usuario->nivel + 1); ?></small>
            <small><?php echo e(config('ecowarriors.xp_por_nivel') - $usuario->xp_nivel); ?> XP para siguiente nivel</small></p>
        <div class="barra" style="background:#dbe9e3"><i style="width:<?php echo e($usuario->xp_nivel); ?>%;background:var(--v3)"></i></div>
        <div class="stats">
            <div><?php echo e($modulos); ?><small>Módulos</small></div>
            <div><?php echo e($logros->where('ok', true)->count()); ?>/<?php echo e($logros->count()); ?><small>Logros</small></div>
            <div><?php echo e($usuario->xp); ?><small>XP total</small></div>
            <div><?php echo e($usuario->racha); ?> 🔥<small>Racha</small></div>
        </div>
    </section>

    <nav class="tabs">
        <a class="<?php echo e($tab === 'logros' ? 'on' : ''); ?>" href="<?php echo e(route('perfil')); ?>">🏅 Logros</a>
        <a class="<?php echo e($tab === 'config' ? 'on' : ''); ?>" href="<?php echo e(route('perfil', ['tab' => 'config'])); ?>">⚙️ Configuración</a>
    </nav>

    <?php if($tab === 'config'): ?>
        <?php if(session('ok')): ?><div class="ok-msg"><?php echo e(session('ok')); ?></div><?php endif; ?>
        <?php $__currentLoopData = $errors->all(); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $e): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><?php if (isset($component)) { $__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.alerta','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('alerta'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?><?php echo e($e); ?> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2)): ?>
<?php $attributes = $__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2; ?>
<?php unset($__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2)): ?>
<?php $component = $__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2; ?>
<?php unset($__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2); ?>
<?php endif; ?><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>

        <div class="grupo"><h4>CUENTA</h4>
            <p>Correo: <b><?php echo e($usuario->email); ?></b></p>
            <details><summary>Editar nombre</summary>
                <form method="POST" action="<?php echo e(route('perfil.nombre')); ?>"><?php echo csrf_field(); ?>
                    <input type="text" name="name" value="<?php echo e(old('name', $usuario->name)); ?>" required>
                    <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>Guardar nombre <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?></form></details>
            <details><summary>Cambiar contraseña</summary>
                <form method="POST" action="<?php echo e(route('perfil.clave')); ?>"><?php echo csrf_field(); ?>
                    <label>Contraseña actual</label><input type="password" name="actual" required>
                    <label>Nueva contraseña</label><input type="password" name="password" required>
                    <label>Confirmar</label><input type="password" name="password_confirmation" required>
                    <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>Cambiar contraseña <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?></form></details>
        </div>

        <form method="POST" action="<?php echo e(route('perfil.preferencias')); ?>" onchange="this.submit()">
            <?php echo csrf_field(); ?>
            <div class="grupo"><h4>NOTIFICACIONES</h4>
                <?php if (isset($component)) { $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.interruptor','data' => ['nombre' => 'push','titulo' => 'Notificaciones push','activo' => $usuario->pref('push', true)]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('interruptor'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['nombre' => 'push','titulo' => 'Notificaciones push','activo' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario->pref('push', true))]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $attributes = $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $component = $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
                <?php if (isset($component)) { $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.interruptor','data' => ['nombre' => 'correos','titulo' => 'Correos de progreso','activo' => $usuario->pref('correos', true)]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('interruptor'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['nombre' => 'correos','titulo' => 'Correos de progreso','activo' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario->pref('correos', true))]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $attributes = $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $component = $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
            </div>
            <div class="grupo"><h4>PREFERENCIAS</h4>
                <?php if (isset($component)) { $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.interruptor','data' => ['nombre' => 'oscuro','titulo' => 'Modo oscuro','activo' => $usuario->pref('oscuro', false)]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('interruptor'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['nombre' => 'oscuro','titulo' => 'Modo oscuro','activo' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario->pref('oscuro', false))]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $attributes = $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $component = $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
                <?php if (isset($component)) { $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.interruptor','data' => ['nombre' => 'sonido','titulo' => 'Efectos de sonido','activo' => $usuario->pref('sonido', true)]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('interruptor'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['nombre' => 'sonido','titulo' => 'Efectos de sonido','activo' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario->pref('sonido', true))]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $attributes = $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $component = $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
                <?php if (isset($component)) { $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.interruptor','data' => ['nombre' => 'racha','titulo' => 'Mostrar racha','activo' => $usuario->pref('racha', true)]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('interruptor'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['nombre' => 'racha','titulo' => 'Mostrar racha','activo' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($usuario->pref('racha', true))]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $attributes = $__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__attributesOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4)): ?>
<?php $component = $__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4; ?>
<?php unset($__componentOriginal8544d14ab7ed3b8e69a4451147f1abd4); ?>
<?php endif; ?>
                <div class="pref"><div><b>Idioma</b><small><?php echo e(['es' => 'Español', 'en' => 'English', 'pt' => 'Português'][$usuario->pref('idioma', 'es')]); ?></small></div>
                    <div class="idiomas"><?php $__currentLoopData = ['es', 'en', 'pt']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $i): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><button name="idioma" value="<?php echo e($i); ?>" class="<?php echo e($usuario->pref('idioma', 'es') === $i ? 'on' : ''); ?>"><?php echo e(strtoupper($i)); ?></button><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div></div>
            </div>
        </form>

        <div class="grupo peligro"><h4 style="color:#d33">ZONA DE PELIGRO</h4>
            <form method="POST" action="<?php echo e(route('salir')); ?>"><?php echo csrf_field(); ?><button>Cerrar sesión →</button></form>
            <details><summary style="color:#d33">Eliminar cuenta</summary>
                <form method="POST" action="<?php echo e(route('perfil.eliminar')); ?>"
                      onsubmit="return confirm('Esto borra tu cuenta y tu progreso. ¿Continuar?')"><?php echo csrf_field(); ?>
                    <label>Escribe tu contraseña para confirmar</label><input type="password" name="actual" required>
                    <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>Eliminar mi cuenta <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?></form></details>
        </div>
    <?php else: ?>
        <p><small><b><?php echo e($logros->where('ok', true)->count()); ?>/<?php echo e($logros->count()); ?> LOGROS</b></small></p>
        <?php $__currentLoopData = $logros; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $l): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <div class="logro <?php echo e($l['ok'] ? '' : 'no'); ?>">
                <span><?php echo e($l['ok'] ? $l['icono'] : '🔒'); ?></span>
                <div><b><?php echo e($l['titulo']); ?></b><br><small><?php echo e($l['texto']); ?></small></div>
            </div>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
    <?php endif; ?>
</main>
<?php if (isset($component)) { $__componentOriginal6ce33471f5d7ced7faa1556e26391384 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal6ce33471f5d7ced7faa1556e26391384 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.navegacion','data' => ['activo' => 'perfil']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('navegacion'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['activo' => 'perfil']); ?>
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

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\EcoWarriors\resources\views/perfil.blade.php ENDPATH**/ ?>