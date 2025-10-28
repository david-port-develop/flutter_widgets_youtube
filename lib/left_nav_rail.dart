import 'package:flutter/material.dart';

/// La barra de navegación vertical a la izquierda de la pantalla.
/// Utiliza [NavigationRail] para una apariencia limpia y estándar.
class LeftNavRail extends StatefulWidget {
  const LeftNavRail({super.key});

  @override
  State<LeftNavRail> createState() => _LeftNavRailState();
}

class _LeftNavRailState extends State<LeftNavRail> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (int index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      labelType: NavigationRailLabelType.all,
      backgroundColor: Colors.black,
      unselectedIconTheme: const IconThemeData(color: Colors.white54),
      selectedIconTheme: const IconThemeData(color: Colors.white),
      unselectedLabelTextStyle: const TextStyle(color: Colors.white54),
      selectedLabelTextStyle: const TextStyle(color: Colors.white),
      destinations: const <NavigationRailDestination>[
        NavigationRailDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: Text('Inicio'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.explore_outlined),
          selectedIcon: Icon(Icons.explore),
          label: Text('Explorar'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.library_music_outlined),
          selectedIcon: Icon(Icons.library_music),
          label: Text('Biblioteca'),
        ),
      ],
    );
  }
}
