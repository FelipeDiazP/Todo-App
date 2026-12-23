import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/components/cards_list_component.dart';
import 'package:todo_app/components/header_component.dart';
import 'package:todo_app/components/tareas_component.dart';
import 'package:todo_app/model/tarea.dart';

class HomePage extends StatefulWidget {
  final List<Tarea> tareas;
  const HomePage({super.key, required this.tareas});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 28),
                  child: HeaderComponent(
                    titulo: "Let's find your\nbest project!",
                  ),
                ),

                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 0,
                  child: Container(
                    height: 56,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Search',
                            style: GoogleFonts.inter(color: Colors.grey),
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFF2B2B2B),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.tune,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Project',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text('All Task'),
                ],
              ),
            ),
            SizedBox(
              height: 290,
              child: widget.tareas.isEmpty
                  ? Center(child: Text('Aun no hay tareas'))
                  : ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      itemCount: widget.tareas.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 16),
                      itemBuilder: (context, i) {
                        final t = widget.tareas[i];
                        return TareasComponent(
                          titulo: t.titulo,
                          descripcion: t.descripcion,
                          icono: t.icono,
                          oscuro: i.isEven,
                        );
                      },
                    ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, top: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tasks',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'View all',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: widget.tareas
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
      ),
    );
  }
}
