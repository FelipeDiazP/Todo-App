import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/components/calendario_header_component.dart';
import 'package:todo_app/components/cards_list_component.dart';
import 'package:todo_app/model/tarea.dart';

class CalendarioPage extends StatefulWidget {
  final List<Tarea> tareas;

  const CalendarioPage({super.key, required this.tareas});

  @override
  State<CalendarioPage> createState() => _CalendarioPageState();
}

class _CalendarioPageState extends State<CalendarioPage> {
  late DateTime seleccionado;

  @override
  void initState() {
    super.initState();
    final hoy = DateTime.now();
    seleccionado = DateTime(hoy.year, hoy.month, hoy.day);
  }

  bool _mismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final tareasDelDia = widget.tareas
        .where((t) => _mismoDia(t.fecha, seleccionado))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          CalendarioHeaderComponent(
            titulo: 'Hola',
            onChanged: (fecha) => setState(() => seleccionado = fecha),
            seleccionado: seleccionado,
          ),
          Expanded(
            child: tareasDelDia.isEmpty
                ? _estadoVacio()
                : ListView(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    children: tareasDelDia
                        .map(
                          (t) => CardListComponent(
                            titulo: t.titulo,
                            descripcion: t.descripcion,
                            icono: t.icono,
                          ),
                        )
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _estadoVacio() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event_available_rounded, size: 56, color: Colors.black26),
          SizedBox(height: 12),
          Text(
            'No tienes tareas para este día',
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
