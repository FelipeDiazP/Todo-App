import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class PreferenciasComponent extends StatefulWidget {
  const PreferenciasComponent({super.key});

  @override
  State<PreferenciasComponent> createState() => _PreferenciasComponentState();
}

class _PreferenciasComponentState extends State<PreferenciasComponent> {
  bool resumenDiario = true;
  bool modoOscuro = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preferencias',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFFF3F4F8),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              _fila(
                icono: Icons.wb_sunny_outlined,
                titulo: 'Resumen diario',
                subtitulo: 'Todos los días · 9:00 AM',
                derecha: Switch(
                  value: resumenDiario,
                  activeTrackColor: Color(0xFF2B2B2B),
                  onChanged: (v) => setState(() => resumenDiario = v),
                ),
              ),
              Divider(height: 1, indent: 16, endIndent: 16),
              _fila(
                icono: Icons.dark_mode_outlined,
                titulo: 'Modo oscuro',
                subtitulo: 'Segun el sistema',
                derecha: Switch(
                  value: modoOscuro,
                  activeTrackColor: Color(0xFF2B2B2B),
                  onChanged: (v) => setState(() => modoOscuro = v),
                ),
              ),
              Divider(height: 1, indent: 16, endIndent: 16),
              _fila(
                icono: Icons.translate_outlined,
                titulo: 'Idioma',
                subtitulo: 'Español',
                derecha: Icon(
                  Icons.chevron_right_outlined,
                  color: Colors.black38,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _fila({
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required Widget derecha,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icono, color: Color(0xFF2B2B2B)),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  subtitulo,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.black38,
                  ),
                ),
              ],
            ),
          ),
          derecha,
        ],
      ),
    );
  }
}
