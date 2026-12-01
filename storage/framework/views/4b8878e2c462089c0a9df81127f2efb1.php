<?php $attributes ??= new \Illuminate\View\ComponentAttributeBag;

$__newAttributes = [];
$__propNames = \Illuminate\View\ComponentAttributeBag::extractPropNames((['nombre', 'titulo', 'activo' => false]));

foreach ($attributes->all() as $__key => $__value) {
    if (in_array($__key, $__propNames)) {
        $$__key = $$__key ?? $__value;
    } else {
        $__newAttributes[$__key] = $__value;
    }
}

$attributes = new \Illuminate\View\ComponentAttributeBag($__newAttributes);

unset($__propNames);
unset($__newAttributes);

foreach (array_filter((['nombre', 'titulo', 'activo' => false]), 'is_string', ARRAY_FILTER_USE_KEY) as $__key => $__value) {
    $$__key = $$__key ?? $__value;
}

$__defined_vars = get_defined_vars();

foreach ($attributes->all() as $__key => $__value) {
    if (array_key_exists($__key, $__defined_vars)) unset($$__key);
}

unset($__defined_vars, $__key, $__value); ?>
<div class="pref">
    <div><b><?php echo e($titulo); ?></b><small><?php echo e($activo ? 'Activado' : 'Desactivado'); ?></small></div>
    <label class="sw"><input type="checkbox" name="<?php echo e($nombre); ?>" value="1" <?php if($activo): echo 'checked'; endif; ?>><i></i></label>
</div>
<?php /**PATH C:\EcoWarriors\resources\views/components/interruptor.blade.php ENDPATH**/ ?>