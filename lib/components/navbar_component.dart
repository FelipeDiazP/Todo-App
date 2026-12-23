import 'package:material_ui/material_ui.dart';

class NavbarComponent extends StatelessWidget {
  final int indiceActual;
  final ValueChanged<int> onTap;

  const NavbarComponent({
    super.key,
    required this.indiceActual,
    required this.onTap,
  });

  static const List<IconData> iconos = [
    Icons.home_rounded,
    Icons.add_circle_rounded,
    Icons.calendar_today_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF2B2B2B),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(iconos.length, (i) {
            final bool activo = i == indiceActual;

            return GestureDetector(
              onTap: () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: activo ? Colors.white : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  iconos[i],
                  color: activo ? const Color(0xFF2B2B2B) : Colors.white70,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
