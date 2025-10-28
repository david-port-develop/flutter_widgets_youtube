import 'package:flutter/material.dart';
import 'package:flutter_widgets_airbnb/content_carousel.dart';

/// El área de contenido principal, que es desplazable y contiene
/// la barra de búsqueda y los carruseles de música.
class MainContentArea extends StatelessWidget {
  const MainContentArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Degradado sutil en el fondo como en YouTube Music
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.grey[900]!, Colors.black],
          stops: const [0.0, 0.4],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(24.0),
        children: const [
          // 1. Barra de búsqueda y perfil de usuario
          _TopSearchBar(),
          SizedBox(height: 32),

          // 2. Carruseles de contenido
          ContentCarousel(title: 'Escuchar de nuevo'),
          SizedBox(height: 32),
          ContentCarousel(title: 'Nuevos lanzamientos'),
          SizedBox(height: 32),
          ContentCarousel(title: 'Listas de éxitos'),
        ],
      ),
    );
  }
}

/// Widget para la barra de búsqueda superior.
class _TopSearchBar extends StatelessWidget {
  const _TopSearchBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Buscar canciones, álbumes, artistas...',
              hintStyle: const TextStyle(color: Colors.white54),
              prefixIcon: const Icon(Icons.search, color: Colors.white70),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        const CircleAvatar(
          radius: 18,
          backgroundColor: Colors.deepPurple,
          child: Text('D'),
        ),
      ],
    );
  }
}
