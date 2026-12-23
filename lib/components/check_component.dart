import 'package:material_ui/material_ui.dart';

class CheckComponent extends StatefulWidget {
  const CheckComponent({super.key});

  @override
  State<CheckComponent> createState() => _CheckComponentState();
}

class _CheckComponentState extends State<CheckComponent> {
  bool marcado = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          marcado = !marcado;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: marcado ? const Color(0xFF2B2B2B) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFF2B2B2B),
            width: 2,
          ),
        ),
        child: marcado
            ? const Icon(Icons.check, color: Colors.white, size: 24)
            : null,
      ),
    );
  }
}