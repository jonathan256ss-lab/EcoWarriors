<?php $__env->startSection('titulo', 'Academia ambiental'); ?>
<?php $__env->startSection('contenido'); ?>
<div class="lp">
    <header class="lp-top">
        <div class="lp-marca"><?php if (isset($component)) { $__componentOriginal987d96ec78ed1cf75b349e2e5981978f = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal987d96ec78ed1cf75b349e2e5981978f = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.logo','data' => ['tam' => 46]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('logo'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['tam' => 46]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal987d96ec78ed1cf75b349e2e5981978f)): ?>
<?php $attributes = $__attributesOriginal987d96ec78ed1cf75b349e2e5981978f; ?>
<?php unset($__attributesOriginal987d96ec78ed1cf75b349e2e5981978f); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal987d96ec78ed1cf75b349e2e5981978f)): ?>
<?php $component = $__componentOriginal987d96ec78ed1cf75b349e2e5981978f; ?>
<?php unset($__componentOriginal987d96ec78ed1cf75b349e2e5981978f); ?>
<?php endif; ?><div><b>ECOWARRIORS</b><small>ACADEMIA AMBIENTAL</small></div></div>
        <?php if(auth()->guard()->check()): ?>
            <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => ['href' => route('inicio'),'secundario' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['href' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(route('inicio')),'secundario' => true]); ?>Mi expedición <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
        <?php else: ?>
            <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => ['href' => route('login'),'secundario' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['href' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(route('login')),'secundario' => true]); ?>Iniciar sesión <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
        <?php endif; ?>
    </header>
    <main class="lp-main">
        <section>
            <span class="lp-pill">APRENDE HACIENDO</span>
            <h1>Convierte tus ideas en <em>acción positiva.</em></h1>
            <p class="lp-sub">Descubre el planeta a través de rutas interactivas, minijuegos y retos que transforman lo aprendido en hábitos reales.</p>
            <div class="acciones">
                <?php if(auth()->guard()->check()): ?>
                    <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => ['href' => route('inicio')]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['href' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(route('inicio'))]); ?>Continuar la expedición → <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
                <?php else: ?>
                    <button type="button" id="btn-comenzar" class="btn">Comenzar la expedición →</button>
                    <?php if (isset($component)) { $__componentOriginal9f9a106a37a0c3572d0517b4822108fd = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.boton','data' => ['href' => route('login'),'secundario' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('boton'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['href' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(route('login')),'secundario' => true]); ?>Ya tengo cuenta <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $attributes = $__attributesOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__attributesOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd)): ?>
<?php $component = $__componentOriginal9f9a106a37a0c3572d0517b4822108fd; ?>
<?php unset($__componentOriginal9f9a106a37a0c3572d0517b4822108fd); ?>
<?php endif; ?>
                <?php endif; ?>
            </div>
            <div class="lp-dato"><span>DATO VIVO</span><b id="dato">Solo el 3% del agua de la Tierra es agua dulce.</b></div>
        </section>
        <section class="escena" aria-label="Planeta Tierra animado">
            <div class="mundo-w">
                <div class="orbita o1"></div>
                <div class="brote"></div>
                <div class="planeta"><div class="tierra"></div></div>
            </div>
            <div class="lp-card c1"><b>🍃</b><div><span class="l"></span><span class="l c"></span></div></div>
            <div class="lp-card c2"><b>➕</b><div><span class="l"></span><span class="l c"></span></div></div>
            <div class="lp-prog"><b>72%</b><div class="bm"><i></i></div><small>MISIÓN COMPLETADA</small></div>
            <div class="lp-stats">
                <div><b><?php echo e($estudiantes); ?></b><small>estudiantes</small></div>
                <div><b><?php echo e($lecciones); ?></b><small>lecciones</small></div>
                <div><b><?php echo e($modulos); ?></b><small>rutas</small></div>
            </div>
        </section>
    </main>
</div>


<div id="bienvenida" class="modal" hidden data-registro="<?php echo e(route('registro')); ?>">
    <div class="modal-caja wm">
        <div class="wm-paso">
            <div style="font-size:54px">🌍</div>
            <h2>¡Bienvenido, guerrero!</h2>
            <p>EcoWarriors es una academia ambiental donde aprendes jugando. Recorrerás un mapa con lecciones cortas, minijuegos y un reto diario que convierten lo que aprendes en hábitos reales.</p>
            <p>Ganas XP, subes de nivel y mantienes tu racha mientras cuidas el planeta.</p>
        </div>
        <div class="wm-paso" hidden>
            <h2>¿Qué vas a aprender?</h2>
            <div class="wm-lista">
                <div class="wm-it"><span>🎓</span><div><b>Módulo educativo</b><br><small>Fundamentos del cuidado ambiental</small></div></div>
                <div class="wm-it"><span>♻️</span><div><b>Clasificación de residuos</b><br><small>Aprende a separar y reciclar</small></div></div>
                <div class="wm-it"><span>💧</span><div><b>Recursos naturales</b><br><small>Agua, suelo, bosques y energía</small></div></div>
                <div class="wm-it"><span>🌡️</span><div><b>Cambio climático</b><br><small>Causas, efectos y soluciones</small></div></div>
            </div>
            <p><small>Cada módulo tiene 3 niveles. Los últimos tres llegarán pronto.</small></p>
        </div>
        <div class="wm-paso" hidden>
            <h2>Tres ideas para empezar</h2>
            <div class="wm-lista">
                <div class="wm-it"><span>🌍</span><div><b>Medio ambiente</b><br><small>Todo lo que nos rodea: aire, agua, suelo, seres vivos y ciudades.</small></div></div>
                <div class="wm-it"><span>🕸️</span><div><b>Ecosistema</b><br><small>Seres vivos que interactúan entre sí y con su entorno.</small></div></div>
                <div class="wm-it"><span>♻️</span><div><b>Sostenibilidad</b><br><small>Usar los recursos de hoy sin quitárselos al mañana.</small></div></div>
            </div>
        </div>
        <div class="wm-pie">
            <button type="button" class="enlace" id="wm-atras">Atrás</button>
            <span class="puntos"><i></i><i></i><i></i></span>
            <button type="button" class="btn" id="wm-sig">Siguiente</button>
        </div>
    </div>
</div>
<script>
(() => {
    const datos = ['Solo el 3% del agua de la Tierra es agua dulce.', 'Cada minuto se pierden 40 campos de fútbol de bosque.',
        'Cerca de un millón de especies están en riesgo de extinción.', 'El 71% de la superficie terrestre está cubierta por agua.'];
    const d = document.getElementById('dato'); let n = 0;
    setInterval(() => { d.style.opacity = 0; setTimeout(() => { d.textContent = datos[n = (n + 1) % datos.length]; d.style.opacity = 1; }, 400); }, 5000);

    const btn = document.getElementById('btn-comenzar'); if (!btn) return;
    const m = document.getElementById('bienvenida'), pasos = [...m.querySelectorAll('.wm-paso')], pts = [...m.querySelectorAll('.puntos i')];
    const atras = document.getElementById('wm-atras'), sig = document.getElementById('wm-sig'); let p = 0;
    const ir = i => { p = i; pasos.forEach((e, k) => e.hidden = k !== p); pts.forEach((e, k) => e.classList.toggle('on', k === p));
        atras.style.visibility = p ? 'visible' : 'hidden'; sig.textContent = p === pasos.length - 1 ? '¡Crear mi cuenta!' : 'Siguiente'; };
    btn.onclick = () => { m.hidden = false; ir(0); };
    atras.onclick = () => ir(p - 1);
    sig.onclick = () => p < pasos.length - 1 ? ir(p + 1) : location.href = m.dataset.registro;
    m.addEventListener('click', e => { if (e.target === m) m.hidden = true; });
    document.addEventListener('keydown', e => { if (e.key === 'Escape') m.hidden = true; });
})();
</script>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\EcoWarriors\resources\views/landing.blade.php ENDPATH**/ ?>