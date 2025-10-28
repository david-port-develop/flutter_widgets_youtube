import 'package:flutter/material.dart';
import 'package:flutter_widgets_airbnb/bottom_player_bar.dart';
import 'package:flutter_widgets_airbnb/left_nav_rail.dart';
import 'package:flutter_widgets_airbnb/main_content_area.dart';

/// El widget principal que construye el esqueleto de la aplicación,
/// imitando la disposición de la web de YouTube Music.
class YoutubeMusicScaffold extends StatelessWidget {
  const YoutubeMusicScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                // 1. Barra de navegación a la izquierda
                const LeftNavRail(),
                // 2. Área de contenido principal (expandida para llenar el espacio)
                const Expanded(child: MainContentArea()),
              ],
            ),
          ),
          // 3. Barra de reproducción en la parte inferior
          const BottomPlayerBar(),
        ],
      ),
    );
  }
}
