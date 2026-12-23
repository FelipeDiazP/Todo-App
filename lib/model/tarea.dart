import 'package:material_ui/material_ui.dart';

class Tarea {
  final String titulo;
  final String descripcion;
  final IconData icono;
  final DateTime fecha;

  const Tarea({
    required this.titulo,
    required this.descripcion,
    required this.icono,
    required this.fecha
  });
}
