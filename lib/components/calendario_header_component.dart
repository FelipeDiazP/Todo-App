import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:todo_app/components/Semana_Selector_Component.dart';

class CalendarioHeaderComponent extends StatelessWidget {
  final String titulo;
  final ValueChanged<DateTime> onChanged;
  final DateTime seleccionado;

  const CalendarioHeaderComponent({
    super.key,
    required this.titulo,
    required this.onChanged,
    required this.seleccionado,
  });

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime.now();
    final esHoy =
        seleccionado.year == hoy.year &&
        seleccionado.month == hoy.month &&
        seleccionado.day == hoy.day;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat('MMMM d, yyyy').format(seleccionado),
              style: GoogleFonts.poppins(color: Colors.black54, fontSize: 17),
            ),
            const SizedBox(height: 15),
            Text(
              esHoy ? 'Today' : DateFormat('EEEE').format(seleccionado),
              style: GoogleFonts.inter(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            const SizedBox(height: 20),
            SemanaSelectorComponent(
              seleccionado: seleccionado,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
