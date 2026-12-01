import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const EcoWarriorsApp());

// =====================================================================
//  COLORES Y TEMA
// =====================================================================
class EcoColors {
  static const verdeOscuro = Color(0xFF0B3D2E);
  static const verde = Color(0xFF1F8F63);
  static const azul = Color(0xFF2F7F9E);
  static const fondo = Color(0xFFEFF5F0);
  static const dorado = Color(0xFFF5C842);
  static const naranja = Color(0xFFE8731A);
  static const rojo = Color(0xFFD93A3A);
}

ThemeData _tema(Brightness b) => ThemeData(
      useMaterial3: true,
      brightness: b,
      colorSchemeSeed: EcoColors.verde,
      scaffoldBackgroundColor:
          b == Brightness.light ? EcoColors.fondo : const Color(0xFF0F1A14),
    );

// =====================================================================
//  ESTADO GLOBAL (ChangeNotifier) - enfoque declarativo:
//  la UI se reconstruye sola cuando este estado cambia.
// =====================================================================
class Logro {
  final IconData icono;
  final Color color;
  final String titulo, descripcion;
  final bool Function(AppState) cumplido;
  Logro(this.icono, this.color, this.titulo, this.descripcion, this.cumplido);
}

final List<Logro> listaLogros = [
  Logro(Icons.eco, EcoColors.verde, 'Primer paso', 'Crea tu cuenta', (a) => a.sesionIniciada),
  Logro(Icons.psychology, const Color(0xFF8E24AA), 'Mente curiosa', 'Responde bien los 4 temas del mapa', (a) => a.temasConXp.length >= 4),
  Logro(Icons.explore, const Color(0xFF1E88E5), 'Brújula dominada', 'Ordena los pasos de la brújula', (a) => a.brujulaCompletada),
  Logro(Icons.menu_book, EcoColors.azul, 'Primera lección', 'Completa 1 lección', (a) => a.leccionesCompletadas >= 1),
  Logro(Icons.spa, const Color(0xFF43A047), 'Semilla lista', 'Completa el Nivel 1', (a) => a.leccionesCompletadas >= 3),
  Logro(Icons.park, const Color(0xFF2E7D32), 'Guardián del bosque', 'Completa el Nivel 2', (a) => a.leccionesCompletadas >= 6),
  Logro(Icons.water, const Color(0xFF0288D1), 'Explorador del océano', 'Completa la expedición', (a) => a.leccionesCompletadas >= 9),
  Logro(Icons.sports_esports, const Color(0xFF8E24AA), 'Primer juego', 'Juega Atrapa y Clasifica', (a) => a.juegosJugados >= 1),
  Logro(Icons.recycling, const Color(0xFF1E88E5), 'Clasificador experto', 'Consigue 50 puntos en el juego', (a) => a.mejorPuntaje >= 50),
  Logro(Icons.local_fire_department, EcoColors.naranja, 'Racha de 3 días', 'Llega a 3 días de racha', (a) => a.racha >= 3),
  Logro(Icons.bolt, const Color(0xFFF9A825), 'Energía 100', 'Suma 100 XP', (a) => a.xp >= 100),
  Logro(Icons.emoji_events, EcoColors.dorado, 'Leyenda verde', 'Suma 500 XP', (a) => a.xp >= 500),
];

class AppState extends ChangeNotifier {
  final Map<String, String> _cuentas = {}; // correo -> contraseña (en memoria)

  bool sesionIniciada = false;
  String nombre = '';
  String correo = '';
  int xp = 0;
  int racha = 1;
  int leccionesCompletadas = 0;
  int juegosJugados = 0;
  int mejorPuntaje = 0;
  bool retoCompletadoHoy = false;
  final Set<int> temasConXp = {};
  bool brujulaCompletada = false;

  bool modoOscuro = false;
  bool pushActivo = true;
  bool correosActivo = true;
  bool sonido = true;
  bool mostrarRacha = true;
  String idioma = 'ES';

  int get nivel => 1 + xp ~/ 100;
  int get xpEnNivel => xp % 100;
  int get logrosDesbloqueados => listaLogros.where((l) => l.cumplido(this)).length;
  String get inicial => nombre.isNotEmpty ? nombre[0].toUpperCase() : '?';
  String get primerNombre => nombre.isNotEmpty ? nombre.split(' ').first : '';

  void _reiniciarProgreso() {
    xp = 0;
    racha = 1;
    leccionesCompletadas = 0;
    juegosJugados = 0;
    mejorPuntaje = 0;
    retoCompletadoHoy = false;
    temasConXp.clear();
    brujulaCompletada = false;
  }

  /// Devuelve null si todo salió bien, o el mensaje de error.
  String? registrar(String nombreCompleto, String email, String pass) {
    final key = email.trim().toLowerCase();
    if (_cuentas.containsKey(key)) return 'Ya existe una cuenta con ese correo.';
    _cuentas[key] = pass;
    nombre = nombreCompleto.trim();
    correo = key;
    _reiniciarProgreso();
    sesionIniciada = true;
    notifyListeners();
    return null;
  }

  void registrarGoogle() {
    nombre = 'Usuario Google';
    correo = 'usuario@gmail.com';
    _cuentas[correo] = 'google';
    _reiniciarProgreso();
    sesionIniciada = true;
    notifyListeners();
  }

  String? iniciarSesion(String email, String pass) {
    final key = email.trim().toLowerCase();
    if (_cuentas[key] == null || _cuentas[key] != pass) {
      return 'Correo o contraseña incorrectos. ¿Aún no tienes cuenta? Regístrate.';
    }
    correo = key;
    if (nombre.isEmpty) nombre = key.split('@').first;
    sesionIniciada = true;
    notifyListeners();
    return null;
  }

  void cerrarSesion() {
    sesionIniciada = false;
    notifyListeners();
  }

  void eliminarCuenta() {
    _cuentas.remove(correo);
    sesionIniciada = false;
    nombre = '';
    correo = '';
    _reiniciarProgreso();
    notifyListeners();
  }

  void cambiarNombre(String n) {
    nombre = n;
    notifyListeners();
  }

  void cambiarPassword(String p) {
    _cuentas[correo] = p;
    notifyListeners();
  }

  void sumarXp(int cantidad) {
    xp = max(0, xp + cantidad);
    notifyListeners();
  }

  void terminarLeccion(int indice, bool paso, int xpGanado) {
    if (paso && indice == leccionesCompletadas) leccionesCompletadas++;
    if (paso) xp += xpGanado;
    notifyListeners();
  }

  /// Devuelve el XP ganado en esta partida.
  int registrarJuego(int puntos, bool gano) {
    juegosJugados++;
    mejorPuntaje = max(mejorPuntaje, puntos);
    var ganado = 0;
    if (gano && !retoCompletadoHoy) {
      retoCompletadoHoy = true;
      ganado = 35;
      xp += ganado;
    }
    notifyListeners();
    return ganado;
  }

  /// +5 XP por responder bien un tema del mapa (solo la primera vez).
  int premiarTema(int i) {
    if (temasConXp.contains(i)) return 0;
    temasConXp.add(i);
    xp += 5;
    notifyListeners();
    return 5;
  }

  /// +10 XP por ordenar bien la brújula (solo la primera vez).
  int premiarBrujula() {
    if (brujulaCompletada) return 0;
    brujulaCompletada = true;
    xp += 10;
    notifyListeners();
    return 10;
  }

  void setModoOscuro(bool v) { modoOscuro = v; notifyListeners(); }
  void setPush(bool v) { pushActivo = v; notifyListeners(); }
  void setCorreos(bool v) { correosActivo = v; notifyListeners(); }
  void setSonido(bool v) { sonido = v; notifyListeners(); }
  void setMostrarRacha(bool v) { mostrarRacha = v; notifyListeners(); }
  void setIdioma(String v) { idioma = v; notifyListeners(); }
}

final AppState app = AppState();

/// Reconstruye su contenido cada vez que cambia el estado global.
class Observa extends StatelessWidget {
  final Widget Function(BuildContext) builder;
  const Observa({super.key, required this.builder});

  @override
  Widget build(BuildContext context) =>
      AnimatedBuilder(animation: app, builder: (c, _) => builder(c));
}

// =====================================================================
//  APP RAÍZ
// =====================================================================
class EcoWarriorsApp extends StatelessWidget {
  const EcoWarriorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: app,
      builder: (context, _) => MaterialApp(
        title: 'EcoWarriors',
        debugShowCheckedModeBanner: false,
        themeMode: app.modoOscuro ? ThemeMode.dark : ThemeMode.light,
        theme: _tema(Brightness.light),
        darkTheme: _tema(Brightness.dark),
        home: const WelcomeScreen(),
        builder: (context, child) => ColoredBox(
          color: app.modoOscuro ? const Color(0xFF0A120D) : const Color(0xFFDDE8DF),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

void _irA(BuildContext context, Widget pantalla, {bool reemplazarTodo = false}) {
  final ruta = MaterialPageRoute(builder: (_) => pantalla);
  if (reemplazarTodo) {
    Navigator.of(context).pushAndRemoveUntil(ruta, (_) => false);
  } else {
    Navigator.of(context).push(ruta);
  }
}

void _aviso(BuildContext context, String texto) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(texto)));
}

// =====================================================================
//  COMPONENTES REUTILIZABLES
// =====================================================================
class Pastilla extends StatelessWidget {
  final String texto;
  final Color color;
  final IconData? icono;
  const Pastilla(this.texto, {super.key, this.color = EcoColors.verde, this.icono});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withAlpha(40),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icono != null) ...[
              Icon(icono, size: 14, color: color),
              const SizedBox(width: 4),
            ],
            Text(texto, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: color)),
          ],
        ),
      );
}

class EcoTextField extends StatelessWidget {
  final String etiqueta, hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? tipo;
  const EcoTextField({
    super.key,
    required this.etiqueta,
    required this.hint,
    required this.controller,
    this.validator,
    this.tipo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(etiqueta.toUpperCase(),
            style: const TextStyle(
                fontWeight: FontWeight.w800, fontSize: 12, color: EcoColors.verde)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: tipo,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
      ],
    );
  }
}

class EcoPasswordField extends StatefulWidget {
  final String etiqueta;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  const EcoPasswordField(
      {super.key, required this.etiqueta, required this.controller, this.validator});

  @override
  State<EcoPasswordField> createState() => _EcoPasswordFieldState();
}

class _EcoPasswordFieldState extends State<EcoPasswordField> {
  bool _ver = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.etiqueta.toUpperCase(),
            style: const TextStyle(
                fontWeight: FontWeight.w800, fontSize: 12, color: EcoColors.verde)),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: !_ver,
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: '••••••••',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
            suffixIcon: IconButton(
              icon: Icon(_ver ? Icons.visibility_off : Icons.visibility),
              onPressed: () => setState(() => _ver = !_ver),
            ),
          ),
        ),
      ],
    );
  }
}

class AuthLayout extends StatelessWidget {
  final String eyebrow, titulo;
  final List<Widget> hijos;
  const AuthLayout({super.key, required this.eyebrow, required this.titulo, required this.hijos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: const Text('Volver al inicio', style: TextStyle(fontSize: 14))),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(eyebrow,
                          style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                              color: EcoColors.verde)),
                      const SizedBox(height: 4),
                      Text(titulo,
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: EcoColors.verde)),
                      const SizedBox(height: 20),
                      ...hijos,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NivelProgresoCard extends StatelessWidget {
  final int nivel, xp, xpMeta;
  const NivelProgresoCard({super.key, required this.nivel, required this.xp, required this.xpMeta});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [EcoColors.verdeOscuro, EcoColors.verde]),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('NIVEL $nivel', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
              Text('$xp/$xpMeta XP', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (xp / xpMeta).clamp(0.0, 1.0),
              minHeight: 10,
              backgroundColor: Colors.white24,
              color: EcoColors.dorado,
            ),
          ),
        ],
      ),
    );
  }
}

class RetoDelDiaCard extends StatelessWidget {
  final String titulo, descripcion;
  final int recompensa;
  final VoidCallback onJugar;
  const RetoDelDiaCard(
      {super.key, required this.titulo, required this.descripcion, required this.recompensa, required this.onJugar});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF8DC),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24), side: const BorderSide(color: EcoColors.dorado)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.event_available, size: 16, color: EcoColors.naranja),
                  SizedBox(width: 4),
                  Text('Reto del día', style: TextStyle(fontWeight: FontWeight.bold, color: EcoColors.naranja)),
                ]),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.star, size: 16, color: EcoColors.dorado),
                  const SizedBox(width: 4),
                  Text('+$recompensa XP', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                ]),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(0xFFD7F5E3),
                  child: Icon(Icons.delete_outline, color: EcoColors.verde, size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(titulo,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: EcoColors.verdeOscuro)),
                      Text(descripcion, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                ),
                FilledButton(onPressed: onJugar, child: const Text('¡JUGAR!')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OpcionCard extends StatelessWidget {
  final IconData icono;
  final String titulo, subtitulo;
  final VoidCallback onTap;
  const OpcionCard({super.key, required this.icono, required this.titulo, required this.subtitulo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ListTile(
        leading: Icon(icono, color: EcoColors.verde),
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitulo),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}

class StatBox extends StatelessWidget {
  final String valor, etiqueta;
  const StatBox(this.valor, this.etiqueta, {super.key});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          margin: const EdgeInsets.all(3),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: EcoColors.verde.withAlpha(30),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Text(valor, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: EcoColors.verde)),
              const SizedBox(height: 2),
              Text(etiqueta, style: const TextStyle(fontSize: 10)),
            ],
          ),
        ),
      );
}

class SeccionConfig extends StatelessWidget {
  final String titulo;
  final List<Widget> hijos;
  final Color color;
  const SeccionConfig({super.key, required this.titulo, required this.hijos, this.color = EcoColors.verde});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: color.withAlpha(60))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(titulo.toUpperCase(),
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1, color: color)),
          ),
          ...hijos,
        ],
      ),
    );
  }
}

class FilaSwitch extends StatelessWidget {
  final String titulo, subtitulo;
  final bool valor;
  final ValueChanged<bool> onChanged;
  const FilaSwitch(
      {super.key, required this.titulo, required this.subtitulo, required this.valor, required this.onChanged});

  @override
  Widget build(BuildContext context) => SwitchListTile(
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        subtitle: Text(subtitulo, style: const TextStyle(fontSize: 11)),
        value: valor,
        onChanged: onChanged,
      );
}

class FilaInfo extends StatelessWidget {
  final String titulo, valor;
  final VoidCallback? onTap;
  final Color? color;
  const FilaInfo(this.titulo, this.valor, {super.key, this.onTap, this.color});

  @override
  Widget build(BuildContext context) => ListTile(
        dense: true,
        title: Text(titulo, style: TextStyle(fontWeight: FontWeight.w600, color: color)),
        trailing: Text(valor, style: TextStyle(color: color ?? EcoColors.verde, fontSize: 12)),
        onTap: onTap,
      );
}

// Diálogo reutilizable para pedir un texto (con su propio ciclo de vida).
Future<String?> pedirTexto(BuildContext context,
    {required String titulo, String inicial = '', bool oculto = false}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _DialogoTexto(titulo: titulo, inicial: inicial, oculto: oculto),
  );
}

class _DialogoTexto extends StatefulWidget {
  final String titulo, inicial;
  final bool oculto;
  const _DialogoTexto({required this.titulo, required this.inicial, required this.oculto});

  @override
  State<_DialogoTexto> createState() => _DialogoTextoState();
}

class _DialogoTextoState extends State<_DialogoTexto> {
  late final TextEditingController _c = TextEditingController(text: widget.inicial);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.titulo),
      content: TextField(controller: _c, obscureText: widget.oculto, autofocus: true),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(context, _c.text.trim()), child: const Text('Guardar')),
      ],
    );
  }
}

class PaginaSimple extends StatelessWidget {
  final String titulo;
  final Widget hijo;
  const PaginaSimple({super.key, required this.titulo, required this.hijo});

  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text(titulo)), body: SafeArea(child: hijo));
}

// =====================================================================
//  BIENVENIDA, REGISTRO E INICIO DE SESIÓN
// =====================================================================
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  static const _menta = Color(0xFF7FD6A8);
  static const _naranja = Color(0xFFE0A030);

  // Controlador para que las tarjetas floten suavemente.
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 5))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _flota(double fase, Widget hijo) => AnimatedBuilder(
        animation: _c,
        builder: (_, child) =>
            Transform.translate(offset: Offset(0, sin(_c.value * 2 * pi + fase) * 6), child: child),
        child: hijo,
      );

  Widget _linea(double ancho, Color color) => Container(
        width: ancho,
        height: 6,
        margin: const EdgeInsets.symmetric(vertical: 2),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
      );

  Widget _tarjeta({required Widget child, double angulo = 0}) => Transform.rotate(
        angle: angulo,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F7F2),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(60), blurRadius: 14, offset: const Offset(0, 6))],
          ),
          child: child,
        ),
      );

  Widget _mancha(double w, double h, double angulo) => Transform.rotate(
        angle: angulo,
        child: Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: const Color(0xFF3DBE80),
            borderRadius: BorderRadius.circular(h),
          ),
        ),
      );

  Widget _planeta() {
    return SizedBox(
      height: 360,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Anillo naranja
          Positioned(
            top: 24,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 260,
                height: 260,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: _naranja),
              ),
            ),
          ),
          // Brote
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 44,
                height: 64,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF9FE8C2), Color(0xFF3DBE80)],
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          // Globo terráqueo
          Positioned(
            top: 74,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 160,
                height: 160,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: Alignment(-0.4, -0.4),
                    radius: 1.0,
                    colors: [Color(0xFF9FE8DA), Color(0xFF2FB5B0), Color(0xFF1B8E9E)],
                  ),
                ),
                child: ClipOval(
                  child: Stack(
                    children: [
                      Positioned(left: 78, top: 46, child: _mancha(54, 38, 0.5)),
                      Positioned(left: 14, top: 92, child: _mancha(52, 44, -0.4)),
                      Positioned(left: -14, top: 40, child: _mancha(36, 44, 0.2)),
                      Positioned(left: 120, top: 100, child: _mancha(50, 40, 0.3)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Tarjeta izquierda
          Positioned(
            top: 90,
            left: 0,
            child: _flota(
              0,
              _tarjeta(
                angulo: -0.15,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.eco, size: 20, color: EcoColors.verde),
                    const SizedBox(width: 8),
                    Column(children: [_linea(44, EcoColors.verde.withAlpha(180)), _linea(32, Colors.black26)]),
                  ],
                ),
              ),
            ),
          ),
          // Tarjeta superior derecha
          Positioned(
            top: 30,
            right: 4,
            child: _flota(
              2,
              _tarjeta(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.add, size: 20, color: Color(0xFF7E57C2)),
                    const SizedBox(width: 8),
                    Column(children: [_linea(52, Colors.black45), _linea(34, Colors.black26)]),
                  ],
                ),
              ),
            ),
          ),
          // Tarjeta 72 %
          Positioned(
            top: 208,
            right: 0,
            child: _flota(
              4,
              _tarjeta(
                angulo: 0.08,
                child: SizedBox(
                  width: 112,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('72%',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: EcoColors.verde)),
                      const SizedBox(height: 4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: const LinearProgressIndicator(value: 0.72, minHeight: 5),
                      ),
                      const SizedBox(height: 6),
                      const Text('MISIÓN COMPLETADA',
                          style: TextStyle(fontSize: 7.5, fontWeight: FontWeight.w800, letterSpacing: 0.5, color: Colors.black54)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Estadísticas
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2B21),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _stat('7', 'estudiantes'),
                      const VerticalDivider(width: 1, color: Colors.white24),
                      _stat('9', 'lecciones'),
                      const VerticalDivider(width: 1, color: Colors.white24),
                      _stat('4', 'rutas'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String valor, String etiqueta) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(valor, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
            Text(etiqueta, style: const TextStyle(fontSize: 9, color: Colors.white70)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B3D2E), Color(0xFF05261C)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cabecera con logo
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(18),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Image.asset('assets/logo.png', fit: BoxFit.contain),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ECOWARRIORS',
                              style: TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2.5, fontSize: 15)),
                          Text('ACADEMIA AMBIENTAL',
                              style: TextStyle(color: _menta, fontSize: 9, letterSpacing: 2)),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withAlpha(15),
                        side: const BorderSide(color: Colors.white24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                      ),
                      onPressed: () => _irA(context, const LoginScreen()),
                      child: const Text('Iniciar sesión', style: TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                const Pastilla('●  APRENDE HACIENDO', color: _menta),
                const SizedBox(height: 18),
                const Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 44, fontWeight: FontWeight.w500, color: Colors.white, height: 1.08),
                    children: [
                      TextSpan(text: 'Convierte tus ideas en '),
                      TextSpan(text: 'acción positiva.', style: TextStyle(color: _menta)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Descubre el planeta a través de rutas interactivas, minijuegos y retos que transforman lo aprendido en hábitos reales.',
                  style: TextStyle(color: Color(0xFFB8E6CC), fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 52),
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () => _irA(context, const RegisterScreen()),
                      child: const Text('Comenzar la expedición →'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 52),
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withAlpha(15),
                        side: const BorderSide(color: Colors.white24),
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () => _irA(context, const LoginScreen()),
                      child: const Text('Ya tengo cuenta'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(color: Colors.white12),
                const SizedBox(height: 4),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('DATO VIVO', style: TextStyle(fontSize: 10, letterSpacing: 2, color: _menta)),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text('Cada minuto se pierden 40 campos de fútbol de bosque.',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _planeta(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String? _validarCorreo(String? v) {
  final t = (v ?? '').trim();
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t)) return 'Escribe un correo válido';
  return null;
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  final _pass = TextEditingController();
  final _confirmar = TextEditingController();
  bool _acepta = false;
  bool _errorTerminos = false;

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    _pass.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  void _enviar() {
    final ok = _form.currentState!.validate();
    setState(() => _errorTerminos = !_acepta);
    if (!ok || !_acepta) return;
    final error = app.registrar(_nombre.text, _correo.text, _pass.text);
    if (error != null) {
      _aviso(context, error);
      return;
    }
    _irA(context, const OnboardingScreen(), reemplazarTodo: true);
  }

  void _google() {
    app.registrarGoogle();
    _aviso(context, 'Demo: inicio con Google simulado.');
    _irA(context, const OnboardingScreen(), reemplazarTodo: true);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'REGISTRO',
      titulo: 'Crea tu cuenta',
      hijos: [
        Form(
          key: _form,
          child: Column(
            children: [
              EcoTextField(
                etiqueta: 'Nombre completo',
                hint: 'Ana García López',
                controller: _nombre,
                validator: (v) => (v ?? '').trim().length < 3 ? 'Escribe tu nombre' : null,
              ),
              const SizedBox(height: 14),
              EcoTextField(
                etiqueta: 'Correo electrónico',
                hint: 'ana@ecowarriors.org',
                controller: _correo,
                tipo: TextInputType.emailAddress,
                validator: _validarCorreo,
              ),
              const SizedBox(height: 14),
              EcoPasswordField(
                etiqueta: 'Contraseña',
                controller: _pass,
                validator: (v) => (v ?? '').length < 6 ? 'Mínimo 6 caracteres' : null,
              ),
              const SizedBox(height: 14),
              EcoPasswordField(
                etiqueta: 'Confirmar',
                controller: _confirmar,
                validator: (v) => v != _pass.text ? 'Las contraseñas no coinciden' : null,
              ),
            ],
          ),
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _acepta,
          onChanged: (v) => setState(() {
            _acepta = v ?? false;
            if (_acepta) _errorTerminos = false;
          }),
          title: const Text('Acepto los Términos de uso y la Política de privacidad.',
              style: TextStyle(fontSize: 12)),
        ),
        if (_errorTerminos)
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('Debes aceptar para continuar',
                style: TextStyle(color: EcoColors.rojo, fontSize: 12)),
          ),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
            onPressed: _enviar,
            child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('UNIRME AHORA', style: TextStyle(letterSpacing: 1.5)), SizedBox(width: 8), Icon(Icons.eco, size: 20)]),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
            onPressed: _google,
            icon: const Text('G', style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF4285F4), fontSize: 18)),
            label: const Text('Continuar con Google'),
          ),
        ),
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context)
                .pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen())),
            child: const Text('¿Ya tienes cuenta? Inicia sesión'),
          ),
        ),
      ],
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _correo.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _entrar() {
    if (!_form.currentState!.validate()) return;
    final error = app.iniciarSesion(_correo.text, _pass.text);
    if (error != null) {
      _aviso(context, error);
      return;
    }
    _irA(context, const MainShell(), reemplazarTodo: true);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'BIENVENIDO DE NUEVO',
      titulo: 'Inicia sesión',
      hijos: [
        Form(
          key: _form,
          child: Column(
            children: [
              EcoTextField(
                etiqueta: 'Correo electrónico',
                hint: 'ana@ecowarriors.org',
                controller: _correo,
                tipo: TextInputType.emailAddress,
                validator: _validarCorreo,
              ),
              const SizedBox(height: 14),
              EcoPasswordField(
                etiqueta: 'Contraseña',
                controller: _pass,
                validator: (v) => (v ?? '').isEmpty ? 'Escribe tu contraseña' : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
            onPressed: _entrar,
            child: const Text('ENTRAR'),
          ),
        ),
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context)
                .pushReplacement(MaterialPageRoute(builder: (_) => const RegisterScreen())),
            child: const Text('¿No tienes cuenta? Regístrate'),
          ),
        ),
      ],
    );
  }
}

// =====================================================================
//  ONBOARDING: MAPA DE APRENDIZAJE + BRÚJULA DE ACCIÓN
// =====================================================================
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pc = PageController();
  int _i = 0;
  static const _total = 3;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _mover(int d) {
    if (d > 0 && _i == _total - 1) {
      _irA(context, const MainShell(), reemplazarTodo: true);
      return;
    }
    _pc.animateToPage(_i + d, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('ECOWARRIORS · Guía de preparación',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: EcoColors.verde)),
                      Text('${_i + 1} de $_total',
                          style: const TextStyle(fontWeight: FontWeight.w800, color: EcoColors.azul)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(value: (_i + 1) / _total, minHeight: 8),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pc,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _i = i),
                children: const [MapaAprendizajePage(), BrujulaPage(), ListoPage()],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(onPressed: _i == 0 ? null : () => _mover(-1), child: const Text('Volver')),
                  FilledButton(
                    onPressed: () => _mover(1),
                    child: Text(_i == _total - 1 ? '¡Comenzar!' : 'Continuar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TemaAmbiental {
  final String eyebrow, titulo, descripcion, ideaClave, practica, pregunta;
  final IconData icono;
  final Color color;
  final List<String> opciones;
  final int correcta;
  const TemaAmbiental({
    required this.eyebrow,
    required this.titulo,
    required this.icono,
    required this.color,
    required this.descripcion,
    required this.ideaClave,
    required this.practica,
    required this.pregunta,
    required this.opciones,
    required this.correcta,
  });
}

const List<TemaAmbiental> temas = [
  TemaAmbiental(
    eyebrow: 'COMPRENDER EL SISTEMA',
    titulo: 'Fundamentos ambientales',
    icono: Icons.eco,
    color: Color(0xFF2E9E5B),
    descripcion:
        'El ambiente une naturaleza, sociedad y economía. Los ecosistemas funcionan como redes: cuando una parte cambia, las demás también pueden verse afectadas.',
    ideaClave: 'Todo está conectado.',
    practica: 'Observa las relaciones entre agua, suelo, aire, seres vivos y actividades humanas.',
    pregunta: 'Si contaminas un río, ¿qué puede pasar?',
    opciones: ['Solo afecta a los peces', 'Puede afectar a todo el ecosistema y a las personas', 'No pasa nada'],
    correcta: 1,
  ),
  TemaAmbiental(
    eyebrow: 'SEPARAR BIEN',
    titulo: 'Clasificación de residuos',
    icono: Icons.recycling,
    color: Color(0xFF1E88E5),
    descripcion:
        'Separar los residuos desde el origen permite recuperar materiales, compostar lo orgánico y evitar contaminación.',
    ideaClave: 'Separar en la fuente.',
    practica: 'Usa el contenedor correcto: orgánico, reciclable, no aprovechable o peligroso.',
    pregunta: '¿Dónde va una cáscara de banano?',
    opciones: ['Contenedor peligroso', 'Contenedor orgánico', 'Contenedor reciclable'],
    correcta: 1,
  ),
  TemaAmbiental(
    eyebrow: 'ACTUAR POR EL CLIMA',
    titulo: 'Cambio climático',
    icono: Icons.thermostat,
    color: Color(0xFFE8731A),
    descripcion:
        'El aumento de gases de efecto invernadero calienta el planeta y altera lluvias, océanos y ecosistemas.',
    ideaClave: 'Las pequeñas emisiones suman.',
    practica: 'Elige una acción esta semana: caminar, ahorrar energía o consumir menos carne.',
    pregunta: '¿Qué acción ayuda a reducir emisiones?',
    opciones: ['Dejar las luces encendidas', 'Ir en bici o caminar', 'Quemar basura'],
    correcta: 1,
  ),
  TemaAmbiental(
    eyebrow: 'CUIDAR LO QUE USAMOS',
    titulo: 'Recursos naturales',
    icono: Icons.water_drop,
    color: Color(0xFF0288D1),
    descripcion:
        'El agua, el suelo, los bosques y la energía son limitados. Usarlos con cuidado asegura que sigan disponibles.',
    ideaClave: 'Usar menos, cuidar más.',
    practica: 'Cierra la llave mientras te cepillas y apaga las luces que no uses.',
    pregunta: '¿Qué ayuda a ahorrar agua?',
    opciones: ['Dejar la manguera abierta', 'Lavar el carro a diario', 'Cerrar la llave al cepillarte'],
    correcta: 2,
  ),
];

class TemaCard extends StatelessWidget {
  final TemaAmbiental tema;
  final bool seleccionado, revisado;
  final VoidCallback onTap;
  const TemaCard({super.key, required this.tema, required this.seleccionado, required this.revisado, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: seleccionado ? 1.0 : 0.95,
      duration: const Duration(milliseconds: 200),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: seleccionado ? tema.color.withAlpha(40) : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: seleccionado ? tema.color : Colors.black12, width: seleccionado ? 2.5 : 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: seleccionado ? tema.color : tema.color.withAlpha(40),
                    child: Icon(tema.icono, size: 18, color: seleccionado ? Colors.white : tema.color),
                  ),
                  Icon(revisado ? Icons.check_circle : Icons.radio_button_unchecked,
                      size: 20, color: revisado ? tema.color : Colors.grey),
                ],
              ),
              const Spacer(),
              Text(tema.titulo, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              const SizedBox(height: 2),
              Text(revisado ? 'Revisado' : 'Toca para ver',
                  style: TextStyle(fontSize: 11, color: revisado ? tema.color : Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class DetalleTema extends StatelessWidget {
  final TemaAmbiental tema;
  final int? respuesta;
  final ValueChanged<int> onResponder;
  final VoidCallback onReintentar;
  const DetalleTema(
      {super.key, required this.tema, required this.respuesta, required this.onResponder, required this.onReintentar});

  Color? _colorOpcion(int i) {
    if (respuesta == null) return null;
    if (i == tema.correcta) return EcoColors.verde;
    if (i == respuesta) return EcoColors.rojo;
    return null;
  }

  Widget _opcion(int i) {
    final c = _colorOpcion(i);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: InkWell(
        onTap: respuesta == null ? () => onResponder(i) : null,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: c?.withAlpha(45),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c ?? tema.color.withAlpha(120), width: 2),
          ),
          child: Row(
            children: [
              Expanded(child: Text(tema.opciones[i])),
              if (c == EcoColors.verde) const Icon(Icons.check_circle, color: EcoColors.verde),
              if (c == EcoColors.rojo) const Icon(Icons.cancel, color: EcoColors.rojo),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24), side: BorderSide(color: tema.color.withAlpha(120), width: 1.5)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tema.eyebrow,
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1, color: tema.color)),
            const SizedBox(height: 4),
            Text(tema.titulo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 22)),
            const SizedBox(height: 8),
            Text(tema.descripcion),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: tema.color.withAlpha(35), borderRadius: BorderRadius.circular(14)),
              child: Text('Idea clave: ${tema.ideaClave}',
                  style: TextStyle(fontWeight: FontWeight.bold, color: tema.color)),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey.withAlpha(35), borderRadius: BorderRadius.circular(14)),
              child: Text.rich(TextSpan(children: [
                TextSpan(text: 'En la práctica: ', style: TextStyle(fontWeight: FontWeight.bold, color: tema.color)),
                TextSpan(text: tema.practica),
              ])),
            ),
            const Divider(height: 28),
            Row(
              children: [
                Icon(Icons.quiz, color: tema.color),
                const SizedBox(width: 8),
                const Text('Comprueba lo aprendido (+5 XP)', style: TextStyle(fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 8),
            Text(tema.pregunta, style: const TextStyle(fontWeight: FontWeight.w600)),
            for (var i = 0; i < tema.opciones.length; i++) _opcion(i),
            if (respuesta != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: respuesta == tema.correcta
                    ? const Text('¡Correcto! Ya dominas este tema.',
                        style: TextStyle(fontWeight: FontWeight.bold, color: EcoColors.verde))
                    : Row(
                        children: [
                          const Expanded(
                            child: Text('Casi. Lee la idea clave e inténtalo otra vez.',
                                style: TextStyle(fontWeight: FontWeight.bold, color: EcoColors.rojo)),
                          ),
                          TextButton(onPressed: onReintentar, child: const Text('Reintentar')),
                        ],
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

class MapaAprendizajePage extends StatefulWidget {
  const MapaAprendizajePage({super.key});

  @override
  State<MapaAprendizajePage> createState() => _MapaAprendizajePageState();
}

class _MapaAprendizajePageState extends State<MapaAprendizajePage> {
  int _sel = 0;
  final Set<int> _revisados = {0};
  final Map<int, int> _respuestas = {};

  void _responder(int i) {
    setState(() => _respuestas[_sel] = i);
    if (i == temas[_sel].correcta) {
      final xp = app.premiarTema(_sel);
      if (xp > 0) _aviso(context, '¡Correcto! +$xp XP');
    }
  }

  @override
  Widget build(BuildContext context) {
    final acertados = _respuestas.entries.where((e) => e.value == temas[e.key].correcta).length;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('MAPA DE APRENDIZAJE',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5, fontSize: 12, color: EcoColors.azul)),
        const SizedBox(height: 4),
        const Text('Conoce los cuatro temas que dominarás',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Toca cada tema, lee su idea clave y responde la pregunta para ganar XP.'),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            Pastilla('${_revisados.length}/${temas.length} revisados', icono: Icons.visibility, color: EcoColors.azul),
            Pastilla('$acertados/${temas.length} dominados', icono: Icons.emoji_events, color: EcoColors.verde),
          ],
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.3,
          children: [
            for (var i = 0; i < temas.length; i++)
              TemaCard(
                tema: temas[i],
                seleccionado: _sel == i,
                revisado: _revisados.contains(i),
                onTap: () => setState(() {
                  _sel = i;
                  _revisados.add(i);
                }),
              ),
          ],
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: KeyedSubtree(
            key: ValueKey(_sel),
            child: DetalleTema(
              tema: temas[_sel],
              respuesta: _respuestas[_sel],
              onResponder: _responder,
              onReintentar: () => setState(() => _respuestas.remove(_sel)),
            ),
          ),
        ),
      ],
    );
  }
}

class PasoData {
  final String numero, titulo, descripcion, ejemplo;
  final IconData icono;
  final Color color;
  const PasoData(this.numero, this.titulo, this.descripcion, this.ejemplo, this.icono, this.color);
}

const List<PasoData> pasos = [
  PasoData('01', 'Observar', 'Identifica el problema, sus causas y a quién afecta.',
      'Ejemplo: ves bolsas plásticas en el río de tu barrio. ¿Quién las dejó y a qué animales afectan?',
      Icons.visibility, Color(0xFF1E88E5)),
  PasoData('02', 'Prevenir', 'Evita generar el impacto antes de intentar repararlo.',
      'Ejemplo: usas una bolsa de tela para no producir más plástico.', Icons.shield, Color(0xFF8E24AA)),
  PasoData('03', 'Actuar', 'Elige una acción concreta, posible y de mayor beneficio.',
      'Ejemplo: organizas con tus vecinos una jornada de recolección.', Icons.directions_run, Color(0xFFE8731A)),
  PasoData('04', 'Comprobar', 'Mide el resultado, aprende y mejora la decisión.',
      'Ejemplo: una semana después cuentas cuánta basura volvió a aparecer.', Icons.fact_check, Color(0xFF2E9E5B)),
];

class PasoCard extends StatelessWidget {
  final PasoData paso;
  final bool seleccionado;
  final VoidCallback onTap;
  const PasoCard({super.key, required this.paso, required this.seleccionado, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: seleccionado ? 1.0 : 0.95,
      duration: const Duration(milliseconds: 200),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: seleccionado ? paso.color.withAlpha(40) : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: seleccionado ? paso.color : Colors.black12, width: seleccionado ? 2.5 : 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: paso.color,
                    child: Icon(paso.icono, size: 18, color: Colors.white),
                  ),
                  Text(paso.numero,
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: paso.color.withAlpha(110))),
                ],
              ),
              const Spacer(),
              Text(paso.titulo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
              const SizedBox(height: 2),
              Text(paso.descripcion, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}

class BrujulaPage extends StatefulWidget {
  const BrujulaPage({super.key});

  @override
  State<BrujulaPage> createState() => _BrujulaPageState();
}

class _BrujulaPageState extends State<BrujulaPage> {
  int _sel = 0;
  final List<int> _mezcla = _crearMezcla();
  final List<int> _orden = []; // pasos colocados en el orden correcto
  int? _error;
  int _fallos = 0;

  static List<int> _crearMezcla() {
    final l = List<int>.generate(pasos.length, (i) => i);
    do {
      l.shuffle(Random());
    } while (l.join() == '0123');
    return l;
  }

  bool get _completo => _orden.length == pasos.length;

  void _tocar(int i) {
    if (_orden.contains(i) || _completo) return;
    if (i == _orden.length) {
      setState(() {
        _orden.add(i);
        _error = null;
      });
      if (_completo) {
        final xp = app.premiarBrujula();
        if (xp > 0) _aviso(context, '¡Brújula dominada! +$xp XP');
      }
    } else {
      setState(() {
        _error = i;
        _fallos++;
      });
      Future.delayed(const Duration(milliseconds: 700), () {
        if (mounted) setState(() => _error = null);
      });
    }
  }

  void _reiniciar() => setState(() {
        _orden.clear();
        _error = null;
        _fallos = 0;
        _mezcla.shuffle();
      });

  Widget _ficha(int i) {
    final p = pasos[i];
    final colocado = _orden.contains(i);
    final color = _error == i ? EcoColors.rojo : (colocado ? EcoColors.verde : p.color);
    return InkWell(
      onTap: () => _tocar(i),
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: colocado ? color : color.withAlpha(35),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(colocado ? Icons.check_circle : p.icono, size: 18, color: colocado ? Colors.white : color),
            const SizedBox(width: 6),
            Text(colocado ? '${_orden.indexOf(i) + 1}. ${p.titulo}' : p.titulo,
                style: TextStyle(fontWeight: FontWeight.bold, color: colocado ? Colors.white : color)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = pasos[_sel];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('TU BRÚJULA DE ACCIÓN',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5, fontSize: 12, color: EcoColors.azul)),
        const SizedBox(height: 4),
        const Text('Un método para resolver problemas ambientales',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Toca cada paso para ver un ejemplo. Luego pon a prueba lo aprendido con la actividad.'),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.3,
          children: [
            for (var i = 0; i < pasos.length; i++)
              PasoCard(paso: pasos[i], seleccionado: _sel == i, onTap: () => setState(() => _sel = i)),
          ],
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Container(
            key: ValueKey(_sel),
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: p.color.withAlpha(35),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: p.color.withAlpha(140)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(p.icono, color: p.color),
                const SizedBox(width: 10),
                Expanded(child: Text(p.ejemplo)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: EcoColors.verde.withAlpha(30),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: EcoColors.verde.withAlpha(80)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: EcoColors.verde,
                child: Text('5R', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Regla esencial de consumo',
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: EcoColors.verde)),
                    SizedBox(height: 4),
                    Text('Rechazar lo innecesario, reducir el consumo, reutilizar y reparar, reciclar correctamente y reintegrar la materia orgánica mediante compostaje.'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22), side: const BorderSide(color: EcoColors.azul, width: 1.5)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.touch_app, color: EcoColors.azul),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text('Actividad: ordena los pasos (+10 XP)',
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text('Un río de tu barrio está lleno de basura. Toca los pasos en el orden correcto para resolverlo.'),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: [for (final i in _mezcla) _ficha(i)]),
                const SizedBox(height: 12),
                if (_completo)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: EcoColors.verde.withAlpha(40), borderRadius: BorderRadius.circular(14)),
                    child: Text('¡Excelente! Ordenaste la brújula con $_fallos fallos.',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: EcoColors.verde)),
                  )
                else
                  Text('Llevas ${_orden.length}/${pasos.length} · Fallos: $_fallos',
                      style: const TextStyle(fontSize: 12)),
                if (_orden.isNotEmpty)
                  TextButton.icon(onPressed: _reiniciar, icon: const Icon(Icons.refresh), label: const Text('Reiniciar')),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ListoPage extends StatelessWidget {
  const ListoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 48, backgroundColor: EcoColors.verde.withAlpha(40), child: const Icon(Icons.eco, size: 56, color: EcoColors.verde)),
            const SizedBox(height: 12),
            Text('¡Todo listo, ${app.primerNombre}!',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: EcoColors.verde)),
            const SizedBox(height: 10),
            const Text('Completa lecciones, juega el reto diario y sube de nivel para proteger el planeta.',
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
//  NAVEGACIÓN PRINCIPAL (StatefulWidget + ciclo de vida)
// =====================================================================
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  @override
  void initState() {
    super.initState(); // se ejecuta una vez al crear la pantalla
    debugPrint('MainShell.initState');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies(); // cambian dependencias (tema, idioma...)
    debugPrint('MainShell.didChangeDependencies');
  }

  @override
  void dispose() {
    debugPrint('MainShell.dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _tab,
          children: [
            InicioTab(onIrA: (i) => setState(() => _tab = i)),
            const ExpedicionTab(),
            const RetoTab(),
            const PerfilTab(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Expedición'),
          NavigationDestination(icon: Icon(Icons.gps_fixed), label: 'Reto'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

// =====================================================================
//  INICIO
// =====================================================================
class InicioTab extends StatelessWidget {
  final void Function(int) onIrA;
  const InicioTab({super.key, required this.onIrA});

  @override
  Widget build(BuildContext context) {
    return Observa(
      builder: (context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ECOWARRIORS',
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, letterSpacing: 1, color: EcoColors.verde)),
                    Text('Centro de expedición', style: TextStyle(fontSize: 11)),
                  ],
                ),
              ),
              if (app.mostrarRacha)
                Pastilla('${app.racha} días', color: EcoColors.naranja, icono: Icons.local_fire_department),
              const SizedBox(width: 6),
              Pastilla('${app.xp} XP', color: const Color(0xFFD4A017), icono: Icons.bolt),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => onIrA(3),
                child: CircleAvatar(
                  backgroundColor: EcoColors.azul,
                  child: Text(app.inicial, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text('Hola, ${app.primerNombre}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          NivelProgresoCard(nivel: app.nivel, xp: app.xpEnNivel, xpMeta: 100),
          const SizedBox(height: 16),
          RetoDelDiaCard(
            titulo: 'Atrapa y Clasifica',
            descripcion: 'Clasifica residuos · 60 segundos · +35 XP si ganas',
            recompensa: 35,
            onJugar: () => _irA(context, const GameScreen()),
          ),
          const SizedBox(height: 12),
          OpcionCard(
            icono: Icons.school,
            titulo: 'Módulo Educativo',
            subtitulo: 'Fundamentos del cuidado ambiental',
            onTap: () => onIrA(1),
          ),
          OpcionCard(
            icono: Icons.map,
            titulo: 'Mapa de aprendizaje',
            subtitulo: 'Los cuatro temas que dominarás',
            onTap: () => _irA(context, const PaginaSimple(titulo: 'Mapa de aprendizaje', hijo: MapaAprendizajePage())),
          ),
          OpcionCard(
            icono: Icons.explore,
            titulo: 'Brújula de acción',
            subtitulo: 'Método para resolver problemas ambientales',
            onTap: () => _irA(context, const PaginaSimple(titulo: 'Brújula de acción', hijo: BrujulaPage())),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  EXPEDICIÓN (niveles y lecciones)
// =====================================================================
enum TipoPregunta { opcion, verdaderoFalso, completar, emparejar, ordenar }

extension TipoPreguntaInfo on TipoPregunta {
  String get etiqueta => switch (this) {
        TipoPregunta.opcion => 'Elige la respuesta',
        TipoPregunta.verdaderoFalso => 'Verdadero o falso',
        TipoPregunta.completar => 'Completa la frase',
        TipoPregunta.emparejar => 'Une las parejas',
        TipoPregunta.ordenar => 'Ordena los pasos',
      };
  IconData get icono => switch (this) {
        TipoPregunta.opcion => Icons.touch_app,
        TipoPregunta.verdaderoFalso => Icons.rule,
        TipoPregunta.completar => Icons.edit_note,
        TipoPregunta.emparejar => Icons.compare_arrows,
        TipoPregunta.ordenar => Icons.format_list_numbered,
      };
}

class Pregunta {
  final TipoPregunta tipo;
  final String texto, explicacion;
  final List<String> opciones; // opción / V-F / completar; en "ordenar" = orden correcto
  final int correcta;
  final List<(String, String)> pares; // solo "emparejar"

  const Pregunta.opcion(this.texto, this.opciones, this.correcta, this.explicacion)
      : tipo = TipoPregunta.opcion,
        pares = const [];

  const Pregunta.verdaderoFalso(this.texto, bool verdadero, this.explicacion)
      : tipo = TipoPregunta.verdaderoFalso,
        opciones = const ['Verdadero', 'Falso'],
        correcta = verdadero ? 0 : 1,
        pares = const [];

  /// Usa ___ en el texto para marcar el hueco.
  const Pregunta.completar(this.texto, this.opciones, this.correcta, this.explicacion)
      : tipo = TipoPregunta.completar,
        pares = const [];

  const Pregunta.emparejar(this.texto, this.pares, this.explicacion)
      : tipo = TipoPregunta.emparejar,
        opciones = const [],
        correcta = 0;

  /// [pasos] debe venir en el orden CORRECTO; la app los baraja sola.
  const Pregunta.ordenar(this.texto, List<String> pasos, this.explicacion)
      : tipo = TipoPregunta.ordenar,
        opciones = pasos,
        pares = const [],
        correcta = 0;
}

class Leccion {
  final String titulo;
  final List<Pregunta> preguntas;
  const Leccion(this.titulo, this.preguntas);
}

class NivelData {
  final String titulo;
  final List<Color> colores;
  final List<Leccion> lecciones;
  const NivelData(this.titulo, this.colores, this.lecciones);
}

const List<NivelData> niveles = [
  NivelData('Nivel 1 — Semilla', [Color(0xFFC8F0B0), Color(0xFF8FD694)], [
    Leccion('Fundamentos del medio ambiente', [
      Pregunta.opcion('¿Qué es un ecosistema?', [
        'Un conjunto de seres vivos y su entorno que interactúan',
        'Un tipo de basura reciclable',
        'Una máquina que limpia el aire'
      ], 0, 'Un ecosistema une a los seres vivos con el agua, el suelo y el aire donde viven.'),
      Pregunta.verdaderoFalso('Si una parte del ambiente cambia, las demás también pueden verse afectadas.', true,
          'Los ecosistemas funcionan como redes: todo está conectado.'),
      Pregunta.emparejar('Une cada elemento con su función', [
        ('Agua', 'Sostiene la vida'),
        ('Suelo', 'Permite que crezcan las plantas'),
        ('Aire', 'Contiene el oxígeno que respiramos'),
        ('Plantas', 'Producen oxígeno'),
      ], 'Agua, suelo, aire y plantas se necesitan entre sí.'),
      Pregunta.completar('Todo en la naturaleza está ___.', ['aislado', 'conectado', 'separado'], 1,
          'La idea clave de los ecosistemas es que todo está conectado.'),
    ]),
    Leccion('Ecosistemas y biodiversidad', [
      Pregunta.opcion('¿Qué es la biodiversidad?', [
        'La cantidad de agua de un río',
        'La variedad de seres vivos de un lugar',
        'El número de habitantes de una ciudad'
      ], 1, 'Biodiversidad es la variedad de especies, genes y ecosistemas.'),
      Pregunta.completar('Los bosques albergan especies y regulan el ___.', ['clima', 'precio', 'ruido'], 0,
          'Los bosques guardan carbono y ayudan a regular lluvias y temperatura.'),
      Pregunta.ordenar('Ordena la cadena alimentaria, desde la fuente de energía', ['Sol', 'Planta', 'Conejo', 'Zorro'],
          'La energía del Sol pasa a las plantas y luego a los animales.'),
      Pregunta.verdaderoFalso('Un ecosistema con más especies suele resistir mejor los cambios.', true,
          'Más variedad significa más "respaldos" cuando algo falla.'),
    ]),
    Leccion('Usa los conceptos', [
      Pregunta.opcion('Un río contaminado afecta a:', [
        'Solo a los peces',
        'Peces, plantas, animales y personas que lo usan',
        'Nadie'
      ], 1, 'La contaminación del agua se propaga por toda la red de vida.'),
      Pregunta.emparejar('Une la acción con su beneficio', [
        ('Cerrar la llave', 'Ahorra agua'),
        ('Apagar luces', 'Ahorra energía'),
        ('Bolsa de tela', 'Reduce plástico'),
        ('Compostar', 'Aprovecha lo orgánico'),
      ], 'Pequeñas acciones diarias tienen efectos reales.'),
      Pregunta.verdaderoFalso('Reducir el consumo de agua es una acción ambiental concreta.', true,
          'Usar menos agua protege un recurso limitado.'),
      Pregunta.ordenar('Ordena la brújula de acción', ['Observar', 'Prevenir', 'Actuar', 'Comprobar'],
          'Primero observas el problema, luego previenes, actúas y compruebas.'),
    ]),
  ]),
  NivelData('Nivel 2 — Bosque', [Color(0xFF8FD694), Color(0xFF5FB8A0)], [
    Leccion('Impacto humano en la naturaleza', [
      Pregunta.opcion('¿Cuál es un impacto humano negativo?', ['Reforestar', 'Deforestación', 'Compostar'], 1,
          'Talar bosques destruye hábitats y libera CO₂.'),
      Pregunta.completar('Los vehículos de combustión emiten sobre todo ___.',
          ['dióxido de carbono', 'helio', 'oxígeno puro'], 0,
          'El CO₂ es el principal gas de efecto invernadero que emiten.'),
      Pregunta.emparejar('Une la causa con su efecto', [
        ('Deforestación', 'Pérdida de hábitat'),
        ('Quemar combustibles', 'Más CO₂ en el aire'),
        ('Basura en ríos', 'Agua contaminada'),
        ('Uso excesivo de agua', 'Escasez'),
      ], 'Cada actividad humana deja una huella concreta.'),
      Pregunta.verdaderoFalso('Las pilas pueden ir al contenedor de orgánicos.', false,
          'Las pilas son residuos peligrosos y van a puntos de recolección especiales.'),
    ]),
    Leccion('Verdadero o falso', [
      Pregunta.verdaderoFalso('El plástico desaparece solo en pocos días.', false,
          'Puede tardar cientos de años en degradarse.'),
      Pregunta.verdaderoFalso('Los residuos orgánicos pueden convertirse en compost.', true,
          'El compost devuelve nutrientes al suelo.'),
      Pregunta.verdaderoFalso('El vidrio se puede reciclar muchas veces sin perder calidad.', true,
          'El vidrio es uno de los materiales más reciclables.'),
      Pregunta.verdaderoFalso('Quemar basura ayuda a reducir emisiones.', false,
          'Quemar basura libera gases tóxicos y CO₂.'),
    ]),
    Leccion('Natural o humano', [
      Pregunta.opcion('Una erupción volcánica es un fenómeno:', ['Natural', 'Causado por el ser humano'], 0,
          'Los volcanes son procesos geológicos naturales.'),
      Pregunta.opcion('Un derrame de petróleo causado por un barco es de origen:', ['Natural', 'Humano'], 1,
          'Fue provocado por una actividad humana.'),
      Pregunta.emparejar('Une cada fenómeno con su origen', [
        ('Terremoto', 'Origen geológico'),
        ('Tala ilegal', 'Origen humano'),
        ('Huracán', 'Origen atmosférico'),
        ('Derrame de petróleo', 'Origen industrial'),
      ], 'Distinguir el origen ayuda a saber cómo prevenir el daño.'),
      Pregunta.verdaderoFalso('El calentamiento global actual se debe principalmente a actividades humanas.', true,
          'Existe amplio consenso científico sobre esto.'),
    ]),
  ]),
  NivelData('Nivel 3 — Océano', [Color(0xFF7CC8D8), Color(0xFF5AA0E0)], [
    Leccion('Sostenibilidad y soluciones', [
      Pregunta.opcion('Sostenibilidad significa:', [
        'Usar todos los recursos ahora',
        'Satisfacer las necesidades de hoy sin comprometer las de futuras generaciones',
        'Ahorrar dinero únicamente'
      ], 1, 'Se trata de cuidar hoy sin quitarle recursos al futuro.'),
      Pregunta.ordenar('Ordena la regla de consumo, de mayor a menor prioridad',
          ['Rechazar', 'Reducir', 'Reutilizar', 'Reciclar'],
          'Lo mejor es no generar residuo; reciclar es el último recurso.'),
      Pregunta.emparejar('Une cada energía con su fuente', [
        ('Solar', 'Luz del sol'),
        ('Eólica', 'Viento'),
        ('Hidráulica', 'Agua en movimiento'),
        ('Biomasa', 'Materia orgánica'),
      ], 'Todas son renovables: se regeneran de forma natural.'),
      Pregunta.opcion('¿Cuál es una energía renovable?', ['Carbón', 'Solar', 'Petróleo'], 1,
          'La energía solar no se agota.'),
    ]),
    Leccion('Biodiversidad avanzada', [
      Pregunta.opcion('¿Qué es una especie endémica?', [
        'La que solo vive en una región determinada',
        'La que vive en todo el mundo',
        'La que ya se extinguió'
      ], 0, 'Endémica = exclusiva de un lugar. Si desaparece allí, desaparece del planeta.'),
      Pregunta.completar('Una gran amenaza para la biodiversidad es la pérdida de ___.', ['hábitat', 'ruido', 'nubes'], 0,
          'Sin hábitat, las especies no pueden alimentarse ni reproducirse.'),
      Pregunta.verdaderoFalso('Las áreas protegidas ayudan a conservar especies.', true,
          'Son zonas donde se limita el daño humano.'),
      Pregunta.emparejar('Une el término con su significado', [
        ('Especie endémica', 'Solo vive en una región'),
        ('Extinción', 'Desaparece para siempre'),
        ('Hábitat', 'Lugar donde vive una especie'),
        ('Área protegida', 'Zona de conservación'),
      ], 'Estos conceptos van de la mano en la conservación.'),
    ]),
    Leccion('Ciclos biogeoquímicos', [
      Pregunta.opcion('¿Qué proceso permite a las plantas liberar oxígeno?', ['Fotosíntesis', 'Evaporación', 'Combustión'], 0,
          'En la fotosíntesis las plantas usan luz, agua y CO₂ y liberan O₂.'),
      Pregunta.ordenar('Ordena el ciclo del agua', ['Evaporación', 'Condensación', 'Precipitación', 'Escorrentía'],
          'El agua sube como vapor, forma nubes, cae como lluvia y vuelve a los ríos.'),
      Pregunta.completar('En el ciclo del agua, el vapor que se enfría forma ___.', ['nubes', 'compost', 'erosión'], 0,
          'Esto se llama condensación.'),
      Pregunta.verdaderoFalso('Las plantas absorben CO₂ durante la fotosíntesis.', true,
          'Por eso los bosques ayudan a regular el clima.'),
    ]),
  ]),
];

enum EstadoLeccion { completada, actual, bloqueada }

class LeccionNodo extends StatelessWidget {
  final String titulo;
  final EstadoLeccion estado;
  final VoidCallback onTap;
  const LeccionNodo(this.titulo, this.estado, {super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final (icono, color) = switch (estado) {
      EstadoLeccion.completada => (Icons.check, EcoColors.verde),
      EstadoLeccion.actual => (Icons.place, EcoColors.rojo),
      EstadoLeccion.bloqueada => (Icons.lock, Colors.grey),
    };
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: estado == EstadoLeccion.actual ? Colors.white : Colors.white70,
              child: Icon(icono, color: color, size: 28),
            ),
            const SizedBox(height: 6),
            if (estado == EstadoLeccion.actual)
              const Pastilla('¡Empieza aquí!', color: EcoColors.verdeOscuro),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(titulo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }
}

class NivelCard extends StatelessWidget {
  final String titulo;
  final List<Color> colores;
  final List<Widget> lecciones;
  const NivelCard({super.key, required this.titulo, required this.colores, required this.lecciones});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colores, begin: Alignment.topCenter, end: Alignment.bottomCenter),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
          ...lecciones,
        ],
      ),
    );
  }
}

class ExpedicionTab extends StatelessWidget {
  const ExpedicionTab({super.key});

  void _abrir(BuildContext context, int idx, Leccion l) {
    if (idx > app.leccionesCompletadas) {
      _aviso(context, 'Completa la lección anterior para desbloquear esta.');
      return;
    }
    _irA(context, LeccionScreen(indice: idx, leccion: l, repaso: idx < app.leccionesCompletadas));
  }

  @override
  Widget build(BuildContext context) {
    return Observa(
      builder: (context) {
        var idx = 0;
        final tarjetas = <Widget>[];
        for (final n in niveles) {
          final nodos = <Widget>[];
          for (final l in n.lecciones) {
            final i = idx;
            final estado = i < app.leccionesCompletadas
                ? EstadoLeccion.completada
                : (i == app.leccionesCompletadas ? EstadoLeccion.actual : EstadoLeccion.bloqueada);
            nodos.add(LeccionNodo(l.titulo, estado, onTap: () => _abrir(context, i, l)));
            idx++;
          }
          tarjetas.add(NivelCard(titulo: n.titulo, colores: n.colores, lecciones: nodos));
          tarjetas.add(const SizedBox(height: 16));
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Módulo educativo', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const Text('Fundamentos del cuidado ambiental'),
            const SizedBox(height: 8),
            const Wrap(spacing: 8, children: [
              Pastilla('+10 pts por correcta', icono: Icons.check_circle),
              Pastilla('-5 pts por incorrecta', icono: Icons.cancel, color: EcoColors.rojo),
            ]),
            const SizedBox(height: 12),
            ...tarjetas,
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------
//  PANTALLA DE LECCIÓN INTERACTIVA
// ---------------------------------------------------------------------
class LeccionScreen extends StatefulWidget {
  final int indice;
  final Leccion leccion;
  final bool repaso;
  const LeccionScreen({super.key, required this.indice, required this.leccion, required this.repaso});

  @override
  State<LeccionScreen> createState() => _LeccionScreenState();
}

class _LeccionScreenState extends State<LeccionScreen> with SingleTickerProviderStateMixin {
  final Random _rand = Random();
  late final AnimationController _shake =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 420));

  // progreso de la lección
  int _p = 0, _vidas = 3;
  int _aciertos = 0, _errores = 0, _xpGanado = 0, _combo = 0, _mejorCombo = 0;
  bool _fin = false, _paso = false;

  // estado de la pregunta actual
  bool? _resuelta; // null = sin responder, true = bien, false = mal
  int? _elegida;
  int _fallos = 0;
  int? _izqSel, _errorIdx;
  final Set<int> _hechos = {};
  List<int> _derOrden = [];
  List<int> _mezcla = [];
  final List<int> _orden = [];

  Pregunta get _q => widget.leccion.preguntas[_p];
  int get _total => widget.leccion.preguntas.length;

  @override
  void initState() {
    super.initState();
    _preparar();
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  List<int> _barajar(int n) {
    final l = List<int>.generate(n, (i) => i);
    if (n < 2) return l;
    bool esIdentidad() {
      for (var i = 0; i < n; i++) {
        if (l[i] != i) return false;
      }
      return true;
    }

    do {
      l.shuffle(_rand);
    } while (esIdentidad());
    return l;
  }

  void _preparar() {
    _resuelta = null;
    _elegida = null;
    _fallos = 0;
    _izqSel = null;
    _errorIdx = null;
    _hechos.clear();
    _orden.clear();
    final q = _q;
    if (q.tipo == TipoPregunta.emparejar) _derOrden = _barajar(q.pares.length);
    if (q.tipo == TipoPregunta.ordenar) _mezcla = _barajar(q.opciones.length);
  }

  void _resolver(bool ok) {
    setState(() {
      _resuelta = ok;
      if (ok) {
        _aciertos++;
        _combo++;
        _mejorCombo = max(_mejorCombo, _combo);
      } else {
        _errores++;
        _vidas--;
        _combo = 0;
      }
    });
    if (!ok) _shake.forward(from: 0);
  }

  void _comprobar() => _resolver(_elegida == _q.correcta);

  void _continuar() {
    if (_vidas <= 0 || _p == _total - 1) {
      _terminar();
      return;
    }
    setState(() {
      _p++;
      _preparar();
    });
  }

  void _terminar() {
    _paso = _vidas > 0 && _aciertos * 2 >= _total;
    _xpGanado = (_paso && !widget.repaso)
        ? max(0, _aciertos * 10 - _errores * 5) + 15 + (_errores == 0 ? 10 : 0)
        : 0;
    if (!widget.repaso) app.terminarLeccion(widget.indice, _paso, _xpGanado);
    setState(() => _fin = true);
  }

  void _reintentar() {
    setState(() {
      _p = 0;
      _vidas = 3;
      _aciertos = 0;
      _errores = 0;
      _combo = 0;
      _mejorCombo = 0;
      _fin = false;
      _preparar();
    });
  }

  Future<void> _salir() async {
    if (_fin) {
      Navigator.pop(context);
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('¿Salir de la lección?'),
        content: const Text('Perderás el progreso de esta lección.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Seguir')),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Salir')),
        ],
      ),
    );
    if (ok == true && mounted) Navigator.pop(context);
  }

  void _limpiarError() {
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _errorIdx = null);
    });
  }

  // ---------------- interacciones ----------------
  void _tocarIzq(int i) {
    if (_resuelta != null || _hechos.contains(i)) return;
    setState(() => _izqSel = i);
  }

  void _tocarDer(int r) {
    if (_resuelta != null || _hechos.contains(r) || _izqSel == null) return;
    if (_izqSel == r) {
      setState(() {
        _hechos.add(r);
        _izqSel = null;
      });
      if (_hechos.length == _q.pares.length) _resolver(_fallos == 0);
    } else {
      setState(() {
        _fallos++;
        _errorIdx = r;
        _izqSel = null;
      });
      _limpiarError();
    }
  }

  void _tocarOrden(int i) {
    if (_resuelta != null || _orden.contains(i)) return;
    if (i == _orden.length) {
      setState(() => _orden.add(i));
      if (_orden.length == _q.opciones.length) _resolver(_fallos == 0);
    } else {
      setState(() {
        _fallos++;
        _errorIdx = i;
      });
      _limpiarError();
    }
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _fin
            ? _resultado()
            : Column(
                children: [
                  _encabezado(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                      child: AnimatedBuilder(
                        animation: _shake,
                        builder: (c, child) => Transform.translate(
                          offset: Offset(sin(_shake.value * pi * 6) * 10 * (1 - _shake.value), 0),
                          child: child,
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: KeyedSubtree(key: ValueKey(_p), child: _cuerpo()),
                        ),
                      ),
                    ),
                  ),
                  _panelInferior(),
                ],
              ),
      ),
    );
  }

  Widget _encabezado() {
    final progreso = (_p + (_resuelta == null ? 0 : 1)) / _total;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(icon: const Icon(Icons.close), onPressed: _salir),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: progreso),
                    duration: const Duration(milliseconds: 350),
                    builder: (c, v, _) => LinearProgressIndicator(value: v, minHeight: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              for (var i = 0; i < 3; i++)
                Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (w, a) => ScaleTransition(scale: a, child: w),
                    child: Icon(
                      i < _vidas ? Icons.favorite : Icons.favorite_border,
                      key: ValueKey('$i-${i < _vidas}'),
                      color: EcoColors.rojo,
                      size: 22,
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 2),
            child: Row(
              children: [
                Expanded(
                  child: Text(widget.leccion.titulo,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: EcoColors.azul)),
                ),
                if (_combo >= 2)
                  Pastilla('Racha x$_combo', color: const Color(0xFF8E24AA), icono: Icons.local_fire_department),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cuerpo() {
    final q = _q;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Row(
          children: [
            Pastilla(q.tipo.etiqueta, color: EcoColors.azul, icono: q.tipo.icono),
            const Spacer(),
            Text('${_p + 1} / $_total', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 14),
        if (q.tipo != TipoPregunta.completar)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(q.texto, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
          ),
        _interaccion(q),
      ],
    );
  }

  Widget _interaccion(Pregunta q) => switch (q.tipo) {
        TipoPregunta.opcion => Column(children: [for (var i = 0; i < q.opciones.length; i++) _opcionTile(i, q)]),
        TipoPregunta.verdaderoFalso => Row(children: [_vfTile(0, q), _vfTile(1, q)]),
        TipoPregunta.completar => _completar(q),
        TipoPregunta.emparejar => _emparejar(q),
        TipoPregunta.ordenar => _ordenar(q),
      };

  /// Colores de borde y fondo según si está elegida / resuelta.
  (Color, Color?) _estilo(int i, int correcta) {
    final sel = _elegida == i;
    if (_resuelta != null) {
      if (i == correcta) return (EcoColors.verde, EcoColors.verde.withAlpha(45));
      if (sel) return (EcoColors.rojo, EcoColors.rojo.withAlpha(45));
    } else if (sel) {
      return (EcoColors.azul, EcoColors.azul.withAlpha(35));
    }
    return (Colors.black26, null);
  }

  Widget _opcionTile(int i, Pregunta q) {
    final (borde, fondo) = _estilo(i, q.correcta);
    final res = _resuelta != null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: res ? null : () => setState(() => _elegida = i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: fondo,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borde, width: 2),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: borde.withAlpha(60),
                child: Text('ABCD'[i],
                    style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: borde == Colors.black26 ? Colors.black54 : borde)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(q.opciones[i], style: const TextStyle(fontSize: 15))),
              if (res && i == q.correcta) const Icon(Icons.check_circle, color: EcoColors.verde),
              if (res && i == _elegida && i != q.correcta) const Icon(Icons.cancel, color: EcoColors.rojo),
            ],
          ),
        ),
      ),
    );
  }

  Widget _vfTile(int i, Pregunta q) {
    final (borde, fondo) = _estilo(i, q.correcta);
    final esV = i == 0;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: _resuelta != null ? null : () => setState(() => _elegida = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 28),
            decoration: BoxDecoration(
              color: fondo,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: borde, width: 2.5),
            ),
            child: Column(
              children: [
                Icon(esV ? Icons.check_circle_outline : Icons.highlight_off,
                    size: 44, color: esV ? EcoColors.verde : EcoColors.rojo),
                const SizedBox(height: 8),
                Text(q.opciones[i], style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _completar(Pregunta q) {
    final partes = q.texto.split('___');
    final palabra = _elegida == null ? null : q.opciones[_elegida!];
    final (Color, Color?) estHueco =
        _elegida == null ? (EcoColors.azul, null) : _estilo(_elegida!, q.correcta);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, height: 1.9),
            children: [
              TextSpan(text: partes[0]),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  constraints: const BoxConstraints(minWidth: 90),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: estHueco.$2,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: estHueco.$1, width: 2),
                  ),
                  child: Text(palabra ?? '     ',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ),
              ),
              TextSpan(text: partes.length > 1 ? partes[1] : ''),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (var i = 0; i < q.opciones.length; i++)
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _resuelta != null ? null : () => setState(() => _elegida = _elegida == i ? null : i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: _estilo(i, q.correcta).$2 ?? EcoColors.azul.withAlpha(20),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: _elegida == i || (_resuelta != null && i == q.correcta)
                            ? _estilo(i, q.correcta).$1
                            : EcoColors.azul.withAlpha(120),
                        width: 2),
                  ),
                  child: Text(q.opciones[i], style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _ficha(String texto, Color color, {bool lleno = false, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: lleno ? color : color.withAlpha(25),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (lleno)
                const Padding(
                  padding: EdgeInsets.only(right: 6),
                  child: Icon(Icons.check, size: 16, color: Colors.white),
                ),
              Flexible(
                child: Text(texto,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13, color: lleno ? Colors.white : null)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emparejar(Pregunta q) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Toca un elemento de la izquierda y luego su pareja.', style: TextStyle(fontSize: 12)),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  for (var i = 0; i < q.pares.length; i++)
                    _ficha(
                      q.pares[i].$1,
                      _hechos.contains(i)
                          ? EcoColors.verde
                          : (_izqSel == i ? EcoColors.naranja : EcoColors.azul),
                      lleno: _hechos.contains(i) || _izqSel == i,
                      onTap: () => _tocarIzq(i),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                children: [
                  for (final r in _derOrden)
                    _ficha(
                      q.pares[r].$2,
                      _errorIdx == r
                          ? EcoColors.rojo
                          : (_hechos.contains(r) ? EcoColors.verde : EcoColors.azul),
                      lleno: _hechos.contains(r) || _errorIdx == r,
                      onTap: () => _tocarDer(r),
                    ),
                ],
              ),
            ),
          ],
        ),
        if (_resuelta == null) Text('Fallos: $_fallos', style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _ordenar(Pregunta q) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Toca los elementos en el orden correcto.', style: TextStyle(fontSize: 12)),
        const SizedBox(height: 10),
        for (final i in _mezcla)
          _ficha(
            _orden.contains(i) ? '${_orden.indexOf(i) + 1}. ${q.opciones[i]}' : q.opciones[i],
            _errorIdx == i ? EcoColors.rojo : (_orden.contains(i) ? EcoColors.verde : EcoColors.azul),
            lleno: _orden.contains(i) || _errorIdx == i,
            onTap: () => _tocarOrden(i),
          ),
        if (_resuelta == null)
          Text('Llevas ${_orden.length}/${q.opciones.length} · Fallos: $_fallos', style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _panelInferior() {
    final q = _q;
    if (_resuelta == null) {
      final auto = q.tipo == TipoPregunta.emparejar || q.tipo == TipoPregunta.ordenar;
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
            onPressed: (auto || _elegida == null) ? null : _comprobar,
            child: Text(auto ? 'COMPLETA LA ACTIVIDAD' : 'COMPROBAR', style: const TextStyle(letterSpacing: 1.2)),
          ),
        ),
      );
    }
    final ok = _resuelta!;
    final c = ok ? EcoColors.verde : EcoColors.rojo;
    final ultima = _vidas <= 0 || _p == _total - 1;
    return TweenAnimationBuilder<double>(
      key: ValueKey('fb$_p'),
      tween: Tween(begin: 1, end: 0),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
      builder: (context, v, child) =>
          Transform.translate(offset: Offset(0, v * 80), child: Opacity(opacity: 1 - v, child: child)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        decoration: BoxDecoration(
          color: c.withAlpha(35),
          border: Border(top: BorderSide(color: c, width: 2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(ok ? Icons.check_circle : Icons.cancel, color: c, size: 28),
                const SizedBox(width: 8),
                Text(ok ? '¡Correcto!' : 'Incorrecto',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c)),
                const Spacer(),
                Pastilla(ok ? '+10 pts' : '-5 pts · -1 vida', color: c),
              ],
            ),
            const SizedBox(height: 8),
            Text(q.explicacion, style: const TextStyle(fontSize: 14)),
            if (!ok && q.tipo != TipoPregunta.emparejar && q.tipo != TipoPregunta.ordenar)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text('Respuesta correcta: ${q.opciones[q.correcta]}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: c)),
              ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: c, minimumSize: const Size.fromHeight(52)),
                onPressed: _continuar,
                child: Text(ultima ? 'VER RESULTADO' : 'CONTINUAR', style: const TextStyle(letterSpacing: 1.2)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultado() {
    final estrellas = !_paso ? 0 : (_errores == 0 ? 3 : (_errores <= 1 ? 2 : 1));
    final sinVidas = _vidas <= 0;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 3; i++)
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: Duration(milliseconds: 500 + i * 300),
                    curve: Curves.elasticOut,
                    builder: (c, v, _) => Transform.scale(
                      scale: v,
                      child: Icon(i < estrellas ? Icons.star : Icons.star_border,
                          size: 60, color: i < estrellas ? EcoColors.dorado : Colors.grey),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(_paso ? '¡Lección completada!' : (sinVidas ? 'Te quedaste sin vidas' : 'Casi lo logras'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: EcoColors.verde)),
            const SizedBox(height: 6),
            Text(_paso
                ? (_errores == 0 ? '¡Perfecto, sin errores!' : 'Buen trabajo, sigue practicando.')
                : 'Repasa las ideas clave e inténtalo de nuevo.'),
            const SizedBox(height: 18),
            Row(
              children: [
                StatBox('$_aciertos', 'Aciertos'),
                StatBox('$_errores', 'Errores'),
                StatBox('x$_mejorCombo', 'Mejor racha'),
                StatBox('$_vidas/3', 'Vidas'),
              ],
            ),
            if (widget.repaso)
              const Padding(padding: EdgeInsets.only(top: 12), child: Text('Repaso: no suma XP')),
            if (_paso && !widget.repaso)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Pastilla('+$_xpGanado XP', color: EcoColors.naranja, icono: Icons.bolt),
              ),
            const SizedBox(height: 24),
            if (!_paso)
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  onPressed: _reintentar,
                  child: const Text('REINTENTAR'),
                ),
              ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver a la expedición'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
//  RETO: ATRAPA Y CLASIFICA
// =====================================================================
enum Categoria { organico, reciclable, noAprovechable, peligroso }

extension CategoriaInfo on Categoria {
  String get nombre => switch (this) {
        Categoria.organico => 'Orgánico',
        Categoria.reciclable => 'Reciclable',
        Categoria.noAprovechable => 'No aprovechable',
        Categoria.peligroso => 'Peligroso',
      };
  IconData get icono => switch (this) {
        Categoria.organico => Icons.eco,
        Categoria.reciclable => Icons.recycling,
        Categoria.noAprovechable => Icons.delete,
        Categoria.peligroso => Icons.warning_amber_rounded,
      };
  Color get color => switch (this) {
        Categoria.organico => const Color(0xFF2E9E5B),
        Categoria.reciclable => const Color(0xFF1E88E5),
        Categoria.noAprovechable => const Color(0xFF8D6E63),
        Categoria.peligroso => const Color(0xFFD93A3A),
      };
}

class Residuo {
  final IconData icono;
  final Color color;
  final String nombre;
  final Categoria categoria;
  const Residuo(this.icono, this.color, this.nombre, this.categoria);
}

const List<Residuo> residuos = [
  // Orgánicos
  Residuo(Icons.eco, Color(0xFF43A047), 'Hojas secas', Categoria.organico),
  Residuo(Icons.local_cafe, Color(0xFF795548), 'Borra de café', Categoria.organico),
  Residuo(Icons.restaurant, Color(0xFFEF6C00), 'Sobras de comida', Categoria.organico),
  Residuo(Icons.bakery_dining, Color(0xFFD98E04), 'Pan viejo', Categoria.organico),
  Residuo(Icons.spa, Color(0xFFE91E63), 'Flor marchita', Categoria.organico),
  // Reciclables
  Residuo(Icons.liquor, Color(0xFF00897B), 'Botella de vidrio', Categoria.reciclable),
  Residuo(Icons.description, Color(0xFF1E88E5), 'Hojas de papel', Categoria.reciclable),
  Residuo(Icons.local_drink, Color(0xFF039BE5), 'Botella plástica', Categoria.reciclable),
  Residuo(Icons.inventory_2, Color(0xFFA1887F), 'Caja de cartón', Categoria.reciclable),
  // No aprovechables
  Residuo(Icons.smoking_rooms, Color(0xFF8D6E63), 'Colilla', Categoria.noAprovechable),
  Residuo(Icons.cleaning_services, Color(0xFFF9A825), 'Esponja usada', Categoria.noAprovechable),
  Residuo(Icons.shopping_bag, Color(0xFF8E24AA), 'Bolsa sucia', Categoria.noAprovechable),
  Residuo(Icons.checkroom, Color(0xFF5C6BC0), 'Ropa rota', Categoria.noAprovechable),
  // Peligrosos
  Residuo(Icons.battery_alert, Color(0xFFE53935), 'Pila', Categoria.peligroso),
  Residuo(Icons.medication, Color(0xFFD81B60), 'Medicina vencida', Categoria.peligroso),
  Residuo(Icons.lightbulb, Color(0xFFFFB300), 'Bombillo', Categoria.peligroso),
  Residuo(Icons.science, Color(0xFF8E24AA), 'Químico', Categoria.peligroso),
];

class TarjetaResiduo extends StatelessWidget {
  final Residuo residuo;
  const TarjetaResiduo({super.key, required this.residuo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 104,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [residuo.color.withAlpha(80), Colors.white],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: residuo.color, width: 2.5),
        boxShadow: [BoxShadow(color: residuo.color.withAlpha(110), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: residuo.color,
            child: Icon(residuo.icono, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(residuo.nombre,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}

class RetoTab extends StatelessWidget {
  const RetoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Observa(
      builder: (context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: EcoColors.verde.withAlpha(40),
              child: const Icon(Icons.delete_outline, size: 52, color: EcoColors.verde),
            ),
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text('¡Atrapa y Clasifica!',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: EcoColors.verde)),
          ),
          const SizedBox(height: 6),
          const Text('Clasifica el residuo en el contenedor correcto antes de que caiga. ¡60 segundos!',
              textAlign: TextAlign.center),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.6,
            children: [
              for (final c in Categoria.values)
                Container(
                  decoration: BoxDecoration(
                    color: c.color.withAlpha(35),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: c.color, width: 2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(c.icono, color: c.color, size: 20),
                      const SizedBox(width: 6),
                      Text(c.nombre, style: TextStyle(fontWeight: FontWeight.bold, color: c.color, fontSize: 13)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          const Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Pastilla('Correcto: +10 pts', icono: Icons.check_circle),
              Pastilla('Error: -5 pts', icono: Icons.cancel, color: EcoColors.rojo),
              Pastilla('Perdido: -2 pts', icono: Icons.timer, color: EcoColors.naranja),
              Pastilla('Combo x3: +5 pts', icono: Icons.local_fire_department, color: Color(0xFF8E24AA)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Mejor puntaje: ${app.mejorPuntaje} · Gana con 50 pts o más'
            '${app.retoCompletadoHoy ? '\nYa cobraste el XP de hoy (puedes seguir jugando)' : ''}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            onPressed: () => _irA(context, const GameScreen()),
            icon: const Icon(Icons.sports_esports),
            label: const Text('¡EMPEZAR JUEGO!', style: TextStyle(letterSpacing: 1.5)),
          ),
        ],
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _duracionMs = 60000;
  static const int _tickMs = 50;

  final Random _rand = Random();
  Timer? _timer;
  int _msRestantes = _duracionMs;
  int _puntos = 0, _aciertos = 0, _errores = 0, _perdidos = 0, _combo = 0;
  late Residuo _actual;
  Residuo? _anterior;
  double _progreso = 0; // 0 = arriba, 1 = abajo
  double _x = 0.5;
  String _mensaje = '¡Toca el contenedor correcto!';
  Color _colorMensaje = EcoColors.azul;
  bool _terminado = false;

  @override
  void initState() {
    super.initState();
    _nuevoResiduo();
    _timer = Timer.periodic(const Duration(milliseconds: _tickMs), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel(); // liberar recursos al salir de la pantalla
    super.dispose();
  }

  void _nuevoResiduo() {
    Residuo r;
    do {
      r = residuos[_rand.nextInt(residuos.length)];
    } while (r == _anterior);
    _anterior = r;
    _actual = r;
    _progreso = 0;
    _x = 0.05 + _rand.nextDouble() * 0.9;
  }

  void _tick() {
    if (!mounted || _terminado) return;
    setState(() {
      _msRestantes -= _tickMs;
      final transcurrido = 1 - _msRestantes / _duracionMs;
      final duracionCaida = 4200 - transcurrido * 1800; // se acelera
      _progreso += _tickMs / duracionCaida;
      if (_progreso >= 1) {
        _combo = 0;
        _puntos -= 2;
        _perdidos++;
        _mensaje = '¡Se perdió! -2';
        _colorMensaje = EcoColors.naranja;
        _nuevoResiduo();
      }
    });
    if (_msRestantes <= 0) _terminar();
  }

  void _clasificar(Categoria c) {
    if (_terminado) return;
    setState(() {
      if (c == _actual.categoria) {
        _combo++;
        _puntos += 10;
        _aciertos++;
        if (_combo % 3 == 0) {
          _puntos += 5;
          _mensaje = '¡Combo x$_combo! +15';
        } else {
          _mensaje = '¡Correcto! +10';
        }
        _colorMensaje = EcoColors.verde;
      } else {
        _combo = 0;
        _puntos -= 5;
        _errores++;
        _mensaje = 'Era ${_actual.categoria.nombre}. -5';
        _colorMensaje = EcoColors.rojo;
      }
      _nuevoResiduo();
    });
  }

  void _terminar() {
    _timer?.cancel();
    _terminado = true;
    final gano = _puntos >= 50;
    final xp = app.registrarJuego(_puntos, gano);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            Icon(gano ? Icons.emoji_events : Icons.timer, color: gano ? EcoColors.dorado : EcoColors.azul),
            const SizedBox(width: 8),
            Text(gano ? '¡Ganaste!' : 'Se acabó el tiempo'),
          ],
        ),
        content: Text(
          'Puntos: $_puntos\nAciertos: $_aciertos · Errores: $_errores · Perdidos: $_perdidos\n\n'
          '${gano ? (xp > 0 ? '+$xp XP ganados' : 'Ya cobraste el XP de hoy') : 'Necesitas 50 puntos para ganar XP'}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: const Text('Salir'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _reiniciar();
            },
            child: const Text('Jugar otra vez'),
          ),
        ],
      ),
    );
  }

  void _reiniciar() {
    setState(() {
      _msRestantes = _duracionMs;
      _puntos = 0;
      _aciertos = 0;
      _errores = 0;
      _perdidos = 0;
      _combo = 0;
      _anterior = null;
      _terminado = false;
      _mensaje = '¡Toca el contenedor correcto!';
      _colorMensaje = EcoColors.azul;
      _nuevoResiduo();
    });
    _timer = Timer.periodic(const Duration(milliseconds: _tickMs), (_) => _tick());
  }

  @override
  Widget build(BuildContext context) {
    final segundos = (_msRestantes / 1000).ceil().clamp(0, 60);
    return Scaffold(
      appBar: AppBar(title: const Text('Atrapa y Clasifica')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Pastilla('$segundos s', color: EcoColors.azul, icono: Icons.timer),
                  if (_combo >= 2) Pastilla('Combo x$_combo', color: const Color(0xFF8E24AA), icono: Icons.local_fire_department),
                  Pastilla('$_puntos pts', color: EcoColors.naranja, icono: Icons.star),
                ],
              ),
            ),
            LinearProgressIndicator(value: _msRestantes / _duracionMs, minHeight: 6),
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) {
                  const ancho = 120.0, alto = 104.0;
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, _actual.color.withAlpha(30)],
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(_mensaje, style: TextStyle(fontWeight: FontWeight.bold, color: _colorMensaje)),
                        ),
                      ),
                      Positioned(
                        left: _x * (c.maxWidth - ancho),
                        top: _progreso.clamp(0.0, 1.0) * (c.maxHeight - alto),
                        child: Transform.rotate(
                          angle: sin(_progreso * 8) * 0.14,
                          child: TarjetaResiduo(residuo: _actual),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Row(
                children: [
                  for (final cat in Categoria.values)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: InkWell(
                          onTap: () => _clasificar(cat),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: cat.color.withAlpha(45),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: cat.color, width: 2),
                            ),
                            child: Column(
                              children: [
                                Icon(cat.icono, color: cat.color, size: 28),
                                const SizedBox(height: 4),
                                Text(cat.nombre,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: cat.color)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
//  PERFIL (logros + configuración)
// =====================================================================
class PerfilTab extends StatefulWidget {
  const PerfilTab({super.key});

  @override
  State<PerfilTab> createState() => _PerfilTabState();
}

class _PerfilTabState extends State<PerfilTab> {
  int _vista = 1; // 0 = logros, 1 = configuración

  Future<void> _editarNombre() async {
    final n = await pedirTexto(context, titulo: 'Editar nombre', inicial: app.nombre);
    if (n != null && n.length >= 3) app.cambiarNombre(n);
  }

  Future<void> _cambiarPassword() async {
    final p = await pedirTexto(context, titulo: 'Nueva contraseña (mín. 6)', oculto: true);
    if (!mounted || p == null) return;
    if (p.length < 6) {
      _aviso(context, 'La contraseña debe tener al menos 6 caracteres');
      return;
    }
    app.cambiarPassword(p);
    _aviso(context, 'Contraseña actualizada');
  }

  void _cerrarSesion() {
    app.cerrarSesion();
    _irA(context, const WelcomeScreen(), reemplazarTodo: true);
  }

  Future<void> _eliminarCuenta() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Eliminar cuenta'),
        content: const Text('Se borrarán tu cuenta y tu progreso. Esta acción no se puede deshacer.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: EcoColors.rojo),
            onPressed: () => Navigator.pop(d, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      app.eliminarCuenta();
      _irA(context, const WelcomeScreen(), reemplazarTodo: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Observa(
      builder: (context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _cabecera(),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 0, icon: Icon(Icons.emoji_events), label: Text('Logros')),
                ButtonSegment(value: 1, icon: Icon(Icons.settings), label: Text('Configuración')),
              ],
              selected: {_vista},
              onSelectionChanged: (s) => setState(() => _vista = s.first),
            ),
          ),
          const SizedBox(height: 14),
          if (_vista == 0) ..._logros() else ..._configuracion(),
        ],
      ),
    );
  }

  Widget _cabecera() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: EcoColors.azul,
                  child: Text(app.inicial,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(app.nombre,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.edit, size: 18),
                            onPressed: _editarNombre,
                          ),
                        ],
                      ),
                      Text(app.correo, style: const TextStyle(fontSize: 12, color: EcoColors.azul)),
                      const SizedBox(height: 4),
                      Wrap(spacing: 6, children: [
                        Pastilla('Nivel ${app.nivel}'),
                        Pastilla('${app.xp} XP', color: const Color(0xFFD4A017), icono: Icons.bolt),
                        Pastilla('${app.racha} días', color: EcoColors.naranja, icono: Icons.local_fire_department),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Nivel ${app.nivel} → ${app.nivel + 1}', style: const TextStyle(fontSize: 11)),
                Text('${100 - app.xpEnNivel} XP para siguiente nivel',
                    style: const TextStyle(fontSize: 11, color: EcoColors.verde, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: app.xpEnNivel / 100, minHeight: 8),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                StatBox('${app.leccionesCompletadas}', 'Lecciones'),
                StatBox('${app.logrosDesbloqueados}/${listaLogros.length}', 'Logros'),
                StatBox('${app.xp}', 'XP Total'),
                StatBox('${app.racha}', 'Racha'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _logros() {
    return [
      for (final l in listaLogros)
        Builder(builder: (context) {
          final ok = l.cumplido(app);
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: (ok ? l.color : Colors.grey).withAlpha(40), child: Icon(ok ? l.icono : Icons.lock, color: ok ? l.color : Colors.grey)),
              title: Text(l.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(l.descripcion),
              trailing: Icon(ok ? Icons.check_circle : Icons.circle_outlined,
                  color: ok ? EcoColors.verde : Colors.grey),
            ),
          );
        }),
    ];
  }

  List<Widget> _configuracion() {
    return [
      SeccionConfig(titulo: 'Cuenta', hijos: [
        FilaInfo('Nivel', 'Nivel ${app.nivel}'),
        FilaInfo('Nombre', 'Editar →', onTap: _editarNombre),
        FilaInfo('Correo', app.correo),
        FilaInfo('Cambiar contraseña', 'Cambiar contraseña →', onTap: _cambiarPassword),
      ]),
      SeccionConfig(titulo: 'Notificaciones', hijos: [
        FilaSwitch(
            titulo: 'Notificaciones push',
            subtitulo: app.pushActivo ? 'Activado' : 'Desactivado',
            valor: app.pushActivo,
            onChanged: app.setPush),
        FilaSwitch(
            titulo: 'Correos de progreso',
            subtitulo: app.correosActivo ? 'Activado' : 'Desactivado',
            valor: app.correosActivo,
            onChanged: app.setCorreos),
      ]),
      SeccionConfig(titulo: 'Preferencias', hijos: [
        FilaSwitch(
            titulo: 'Modo oscuro',
            subtitulo: app.modoOscuro ? 'Activado' : 'Desactivado',
            valor: app.modoOscuro,
            onChanged: app.setModoOscuro),
        FilaSwitch(
            titulo: 'Efectos de sonido',
            subtitulo: app.sonido ? 'Activado' : 'Desactivado',
            valor: app.sonido,
            onChanged: app.setSonido),
        FilaSwitch(
            titulo: 'Mostrar racha',
            subtitulo: app.mostrarRacha ? 'Activado' : 'Desactivado',
            valor: app.mostrarRacha,
            onChanged: app.setMostrarRacha),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
          child: Row(
            children: [
              const Expanded(child: Text('Idioma', style: TextStyle(fontWeight: FontWeight.w600))),
              SegmentedButton<String>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: 'ES', label: Text('ES')),
                  ButtonSegment(value: 'EN', label: Text('EN')),
                  ButtonSegment(value: 'PT', label: Text('PT')),
                ],
                selected: {app.idioma},
                onSelectionChanged: (s) => app.setIdioma(s.first),
              ),
            ],
          ),
        ),
      ]),
      SeccionConfig(titulo: 'Zona de peligro', color: EcoColors.rojo, hijos: [
        FilaInfo('Cerrar sesión', '→', color: EcoColors.rojo, onTap: _cerrarSesion),
        FilaInfo('Eliminar cuenta', '→', color: EcoColors.rojo, onTap: _eliminarCuenta),
      ]),
    ];
  }
}