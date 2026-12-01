<?php $__env->startSection('titulo', 'Iniciar sesión'); ?>
<?php $__env->startSection('contenido'); ?>
<main class="split">
    <aside class="lado"><b class="logo"><?php if (isset($component)) { $__componentOriginal987d96ec78ed1cf75b349e2e5981978f = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal987d96ec78ed1cf75b349e2e5981978f = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.logo','data' => ['tam' => 40]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('logo'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['tam' => 40]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal987d96ec78ed1cf75b349e2e5981978f)): ?>
<?php $attributes = $__attributesOriginal987d96ec78ed1cf75b349e2e5981978f; ?>
<?php unset($__attributesOriginal987d96ec78ed1cf75b349e2e5981978f); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal987d96ec78ed1cf75b349e2e5981978f)): ?>
<?php $component = $__componentOriginal987d96ec78ed1cf75b349e2e5981978f; ?>
<?php unset($__componentOriginal987d96ec78ed1cf75b349e2e5981978f); ?>
<?php endif; ?> ECOWARRIORS</b><h1>Tu expedición <em>continúa.</em></h1></aside>
    <section class="centro">
        <form class="tarjeta" method="POST" action="<?php echo e(route('login')); ?>">
            <?php echo csrf_field(); ?>
            <a class="v" href="<?php echo e(route('landing')); ?>">← Volver al inicio</a>
            <h2>Iniciar sesión</h2>
            <?php if(session('estado')): ?><div class="ok-msg"><?php echo e(session('estado')); ?></div><?php endif; ?>
            <?php $__currentLoopData = $errors->all(); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $error): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><?php if (isset($component)) { $__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.alerta','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('alerta'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?><?php echo e($error); ?> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2)): ?>
<?php $attributes = $__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2; ?>
<?php unset($__attributesOriginal5a24ad53a597d4ec9d7665cebf2a8aa2); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2)): ?>
<?php $component = $__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2; ?>
<?php unset($__componentOriginal5a24ad53a597d4ec9d7665cebf2a8aa2); ?>
<?php endif; ?><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            <label for="c">Correo electrónico</label>
            <input id="c" type="email" name="email" value="<?php echo e(old('email')); ?>" required>
            <label for="p">Contraseña</label>
            <input id="p" type="password" name="password" required>
            <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>Entrar <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
            <p class="pie"><a href="<?php echo e(route('password.request')); ?>">¿Olvidaste tu contraseña?</a></p>
            <p class="pie">¿Eres nuevo? <a href="<?php echo e(route('registro')); ?>">Crea tu cuenta</a></p>
        </form>
    </section>
</main>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\EcoWarriors\resources\views/auth/login.blade.php ENDPATH**/ ?>