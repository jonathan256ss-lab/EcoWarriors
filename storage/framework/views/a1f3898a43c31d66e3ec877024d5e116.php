<?php $attributes ??= new \Illuminate\View\ComponentAttributeBag;

$__newAttributes = [];
$__propNames = \Illuminate\View\ComponentAttributeBag::extractPropNames((['activo' => 'inicio']));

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

foreach (array_filter((['activo' => 'inicio']), 'is_string', ARRAY_FILTER_USE_KEY) as $__key => $__value) {
    $$__key = $$__key ?? $__value;
}

$__defined_vars = get_defined_vars();

foreach ($attributes->all() as $__key => $__value) {
    if (array_key_exists($__key, $__defined_vars)) unset($$__key);
}

unset($__defined_vars, $__key, $__value); ?>

<aside class="side">
    <div class="side-logo"><?php if (isset($component)) { $__componentOriginal987d96ec78ed1cf75b349e2e5981978f = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal987d96ec78ed1cf75b349e2e5981978f = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.logo','data' => ['tam' => 44]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('logo'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['tam' => 44]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal987d96ec78ed1cf75b349e2e5981978f)): ?>
<?php $attributes = $__attributesOriginal987d96ec78ed1cf75b349e2e5981978f; ?>
<?php unset($__attributesOriginal987d96ec78ed1cf75b349e2e5981978f); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal987d96ec78ed1cf75b349e2e5981978f)): ?>
<?php $component = $__componentOriginal987d96ec78ed1cf75b349e2e5981978f; ?>
<?php unset($__componentOriginal987d96ec78ed1cf75b349e2e5981978f); ?>
<?php endif; ?><div><b>ECOWARRIORS</b><small>Academia ambiental</small></div></div>
    <a class="<?php echo e($activo === 'inicio' ? 'on' : ''); ?>" href="<?php echo e(route('inicio')); ?>">🏠 Inicio</a>
    <a class="<?php echo e($activo === 'expedicion' ? 'on' : ''); ?>" href="<?php echo e(route('expedicion')); ?>">🗺️ Expedición</a>
    <button type="button" class="side-reto" data-reto>🎯 Reto diario</button>
    <a class="<?php echo e($activo === 'perfil' ? 'on' : ''); ?>" href="<?php echo e(route('perfil')); ?>">👤 Perfil</a>
    <div class="side-xp">⚡ <?php echo e(auth()->user()->xp); ?> XP · Nivel <?php echo e(auth()->user()->nivel); ?></div>
    <form method="POST" action="<?php echo e(route('salir')); ?>"><?php echo csrf_field(); ?><button class="side-salir">Cerrar sesión</button></form>
</aside>
<nav class="nav">
    <a class="<?php echo e($activo === 'inicio' ? 'on' : ''); ?>" href="<?php echo e(route('inicio')); ?>"><span>🏠</span>Inicio</a>
    <a class="<?php echo e($activo === 'expedicion' ? 'on' : ''); ?>" href="<?php echo e(route('expedicion')); ?>"><span>🗺️</span>Expedición</a>
    <button type="button" class="reto-btn" data-reto aria-label="Reto diario">🎯</button>
    <a class="<?php echo e($activo === 'perfil' ? 'on' : ''); ?>" href="<?php echo e(route('perfil')); ?>"><span>👤</span>Perfil</a>
</nav>


<div id="reto" class="modal" hidden data-url="<?php echo e(route('reto')); ?>" data-meta="<?php echo e(config('ecowarriors.reto_meta')); ?>"
     data-sonido="<?php echo e(auth()->user()->pref('sonido', true) ? 1 : 0); ?>">
    <div class="modal-caja">
        <section id="reto-intro">
            <div style="font-size:54px">🗑️</div>
            <h2>¡Atrapa y Clasifica!</h2>
            <p>Arrastra cada residuo al contenedor correcto antes de que caiga. ¡60 segundos!</p>
            <div class="cats">
                <div class="cat c-organico">🌱 Orgánico</div><div class="cat c-reciclable">♻️ Reciclable</div>
                <div class="cat c-no">⚫ No aprovechable</div><div class="cat c-peligroso">⚠️ Peligroso</div>
            </div>
            <p><small>✅ Correcto: +10 pts · ❌ Error: −5 pts · ⏱️ Perdido: −2 pts</small></p>
            <button type="button" id="reto-ini" class="btn" style="width:100%">🎮 ¡EMPEZAR JUEGO!</button>
            <button type="button" id="reto-no" class="enlace">Ahora no</button>
        </section>
        <section id="reto-juego" hidden>
            <div class="hud"><span>⏱️ <span id="t">60</span> s</span><span>⭐ <span id="p">0</span> pts</span></div>
            <div id="campo">
                <div class="cubos">
                    <div class="cubo c-organico" data-cat="organico">🌱<br>Orgánico</div>
                    <div class="cubo c-reciclable" data-cat="reciclable">♻️<br>Reciclable</div>
                    <div class="cubo c-no" data-cat="no">⚫<br>No aprov.</div>
                    <div class="cubo c-peligroso" data-cat="peligroso">⚠️<br>Peligroso</div>
                </div>
            </div>
        </section>
        <section id="reto-fin" hidden>
            <div style="font-size:54px">🏁</div>
            <h2><span id="fin-p">0</span> puntos</h2>
            <p id="fin-m"></p>
            <button type="button" id="reto-otra" class="btn" style="width:100%">Jugar otra vez</button>
            <button type="button" id="reto-cerrar" class="enlace">Cerrar</button>
        </section>
    </div>
</div>
<script src="<?php echo e(asset('js/reto.js')); ?>" defer></script>
<?php /**PATH C:\EcoWarriors\resources\views/components/navegacion.blade.php ENDPATH**/ ?>