import 'package:material_ui/material_ui.dart';
import 'package:todo_app/components/perfil_header_component.dart';

import 'package:todo_app/components/preferencias_component.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2B2B2B),
      body: Column(
        children: [
          PerfilHeaderComponent(
            nombre: 'Marimar Reyes',
            profesion: 'Uso personal · Enfoque diario',
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [PreferenciasComponent()],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
