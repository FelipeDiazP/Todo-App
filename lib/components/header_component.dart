import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderComponent extends StatelessWidget {
  final String saludo;
  final String titulo;
  final Color colorFondo;
  final Color colorTexto;
  final IconData icono;
  final bool mostrarAvatar;
  final double espacioAbajo;
  final Widget? izquierda; // ej: botón de cerrar
  final Widget? abajo; // ej: campo de texto

  const HeaderComponent({
    super.key,
    this.saludo = 'Hey Ivan!',
    required this.titulo,
    this.colorFondo = const Color(0xFF2B2B2B),
    this.colorTexto = Colors.white,
    this.icono = Icons.person,
    this.mostrarAvatar = true,
    this.espacioAbajo = 48,
    this.izquierda,
    this.abajo,
  });

  @override
  Widget build(BuildContext context) {
    final avatar = CircleAvatar(
      radius: 24,
      backgroundColor: colorTexto,
      child: Icon(icono, size: 28, color: colorFondo),
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 16, 24, espacioAbajo),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fila superior: izquierda y avatar
              if (izquierda != null || mostrarAvatar)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    izquierda ?? const SizedBox(),
                    if (mostrarAvatar) avatar,
                  ],
                ),
              const SizedBox(height: 16),

              // Textos
              Text(
                saludo,
                style: GoogleFonts.poppins(fontSize: 12, color: colorTexto),
              ),
              const SizedBox(height: 8),
              Text(
                titulo,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  color: colorTexto,
                  fontWeight: FontWeight.w700,
                ),
              ),

              // Widget inferior opcional (campo de texto)
              if (abajo != null) ...[const SizedBox(height: 20), abajo!],
            ],
          ),
        ),
      ),
    );
  }
}
