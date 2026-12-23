import 'package:material_ui/material_ui.dart';

class TareasComponent extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final IconData icono;
  final bool oscuro;

  const TareasComponent({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.icono,
    this.oscuro = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color fondo = oscuro
        ? const Color(0xFF2B2B2B)
        : const Color(0xFFEEF2FF);
    final Color colorTitulo = oscuro ? Colors.white : const Color(0xFF2B2B2B);
    final Color colorTexto = oscuro ? Colors.white70 : Colors.grey;
    final Color fondoIcono = oscuro ? Colors.white : const Color(0xFF2B2B2B);
    final Color colorIcono = oscuro ? const Color(0xFF2B2B2B) : Colors.white;

    return Container(
      width: 230,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: fondoIcono,
            child: Icon(icono, size: 20, color: colorIcono),
          ),
          const SizedBox(height: 10),
          Text(
            titulo,
            style: TextStyle(
              color: colorTitulo,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            descripcion,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colorTexto,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          if (oscuro)
            const Align(
              alignment: Alignment.bottomRight,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 20,
                  color: Color(0xFF2B2B2B),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
