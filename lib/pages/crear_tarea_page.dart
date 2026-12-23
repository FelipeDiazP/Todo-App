import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/components/header_component.dart';
import 'package:todo_app/model/tarea.dart';

class CrearTareaPage extends StatefulWidget {
  final void Function(Tarea) onCrear;
  final VoidCallback onCancelar;

  const CrearTareaPage({
    super.key,
    required this.onCrear,
    required this.onCancelar,
  });

  @override
  State<CrearTareaPage> createState() => _CrearTareaPageState();
}

class _CrearTareaPageState extends State<CrearTareaPage> {
  static const Color oscuro = Color(0xFF2B2B2B);
  static const Color gris = Color(0xFFF3F4F8);

  final TextEditingController tituloController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();

  int iconoSeleccionado = 0;

  DateTime fechaSeleccionada = DateTime.now();

  Future<void> _elegirFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaSeleccionada,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (fecha != null) setState(() => fechaSeleccionada = fecha);
  }

  final List<IconData> iconos = const [
    Icons.task_alt_rounded,
    Icons.home_outlined,
    Icons.favorite_border_rounded,
    Icons.shopping_bag_outlined,
    Icons.menu_book_outlined,
  ];

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  void _guardar() {
    final titulo = tituloController.text.trim();
    if (titulo.isEmpty) return;

    widget.onCrear(
      Tarea(
        titulo: titulo,
        descripcion: descripcionController.text.trim(),
        icono: iconos[iconoSeleccionado],
        fecha: fechaSeleccionada,
      ),
    );

    tituloController.clear();
    descripcionController.clear();
    setState(() {
      iconoSeleccionado = 0;
      fechaSeleccionada = DateTime.now();
    });
  }

  Widget _etiqueta(String texto) {
    return Text(
      texto,
      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
    );
  }

  Widget _punto({required bool relleno}) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: relleno ? oscuro : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: oscuro, width: 2),
      ),
    );
  }

  Widget _seccion({
    required String titulo,
    required Widget hijo,
    bool relleno = false,
    bool ultima = false,
  }) {
    final fila = Row(
      crossAxisAlignment: ultima
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.stretch,
      children: [
        Column(
          children: [
            _punto(relleno: relleno),
            if (!ultima)
              Expanded(child: Container(width: 1.5, color: Colors.black26)),
          ],
        ),
        SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: ultima ? 0 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_etiqueta(titulo), SizedBox(height: 12), hijo],
            ),
          ),
        ),
      ],
    );
    return ultima ? fila : IntrinsicHeight(child: fila);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oscuro, // el fondo oscuro se ve detrás de la hoja
      body: Column(
        children: [
          HeaderComponent(
            saludo: 'Nueva tarea',
            titulo: '¿Qué vas a lograr hoy?',
            espacioAbajo: 24,
            izquierda: GestureDetector(
              onTap: widget.onCancelar,
              child: const CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white,
                child: Icon(Icons.close, color: oscuro),
              ),
            ),
            abajo: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.edit_note_rounded, color: oscuro),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: tituloController,
                      style: GoogleFonts.poppins(fontSize: 14),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Título de tu tarea...',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Hoja blanca
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  // Barrita de arrastre
                  Container(
                    margin: const EdgeInsets.only(top: 12, bottom: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                      child: Column(
                        children: [
                          // Ícono
                          _seccion(
                            titulo: 'Ícono',
                            relleno: true,
                            hijo: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: gris,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(iconos.length, (i) {
                                  final activo = i == iconoSeleccionado;
                                  return GestureDetector(
                                    onTap: () =>
                                        setState(() => iconoSeleccionado = i),
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: activo ? oscuro : Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        iconos[i],
                                        size: 20,
                                        color: activo ? Colors.white : oscuro,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),

                          // Descripción
                          _seccion(
                            titulo: 'Descripción',
                            hijo: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: gris,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: TextField(
                                controller: descripcionController,
                                maxLines: 6,
                                style: GoogleFonts.poppins(fontSize: 13),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Escribe los detalles o notas de tu tarea...',
                                  hintStyle: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.black45,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Fecha (última: sin línea hacia abajo)
                          _seccion(
                            titulo: 'Fecha',
                            ultima: true,
                            hijo: GestureDetector(
                              onTap: _elegirFecha,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: gris,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today_rounded,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      '${fechaSeleccionada.day}/${fechaSeleccionada.month}/${fechaSeleccionada.year}',
                                      style: GoogleFonts.poppins(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Botones
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: GestureDetector(
                            onTap: widget.onCancelar,
                            child: Container(
                              height: 52,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: gris,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                'Cancelar',
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 3,
                          child: GestureDetector(
                            onTap: _guardar,
                            child: Container(
                              height: 52,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: oscuro,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Crear tarea',
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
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
          ),
        ],
      ),
    );
  }
}
