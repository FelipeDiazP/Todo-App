import 'package:material_ui/material_ui.dart';
import 'package:todo_app/components/navbar_component.dart';
import 'package:todo_app/model/tarea.dart';
import 'package:todo_app/pages/calendario_page.dart';
import 'package:todo_app/pages/crear_tarea_page.dart';
import 'package:todo_app/pages/home_page.dart';
import 'package:todo_app/pages/perfil_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int indice = 0;
  final List<Tarea> tareas = [];

  void agregarTarea(Tarea tarea) {
    setState(() {
      tareas.add(tarea);
      indice = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      HomePage(tareas: tareas),
      CrearTareaPage(
        onCrear: agregarTarea,
        onCancelar: () => setState(() => indice = 0),
      ),
      CalendarioPage(tareas: tareas),
      PerfilPage(),
    ];

    return Scaffold(
      body: IndexedStack(index: indice, children: paginas),
      bottomNavigationBar: NavbarComponent(
        indiceActual: indice,
        onTap: (i) => setState(() => indice = i),
      ),
    );
  }
}
