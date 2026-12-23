import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class SemanaSelectorComponent extends StatelessWidget {
  final DateTime seleccionado;
  final ValueChanged<DateTime> onChanged;

  const SemanaSelectorComponent({
    super.key,
    required this.seleccionado,
    required this.onChanged,
  });

  bool _mismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    // La semana se calcula a partir del día seleccionado
    final lunes = DateTime(
      seleccionado.year,
      seleccionado.month,
      seleccionado.day - (seleccionado.weekday - 1),
    );
    final dias = List.generate(
      7,
      (i) => DateTime(lunes.year, lunes.month, lunes.day + i),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: dias.map((dia) {
        final activo = _mismoDia(dia, seleccionado);
        return GestureDetector(
          onTap: () => onChanged(dia),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: activo ? const Color(0xFF2B2B2B) : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${dia.day}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: activo ? FontWeight.w600 : FontWeight.w400,
                    color: activo ? Colors.white : Colors.black38,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('E').format(dia),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: activo ? Colors.white : Colors.black38,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: activo ? Colors.white : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
