<!DOCTYPE html>
<html lang="<?php echo e(str_replace('_', '-', app()->getLocale())); ?>">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="<?php echo e(csrf_token()); ?>">
    <title><?php echo $__env->yieldContent('titulo', 'Academia ambiental'); ?> · <?php echo e(config('app.name')); ?></title>
    <link href="https://fonts.googleapis.com/css2?family=Jost:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="<?php echo e(asset('img/favicon.png')); ?>">
    <link rel="stylesheet" href="<?php echo e(asset('css/eco.css')); ?>">
</head>
<body class="<?php echo e(auth()->check() && auth()->user()->pref('oscuro', false) ? 'oscuro' : ''); ?>">
    <?php echo $__env->yieldContent('contenido'); ?>
</body>
</html>
<?php /**PATH C:\EcoWarriors\resources\views/layouts/base.blade.php ENDPATH**/ ?>