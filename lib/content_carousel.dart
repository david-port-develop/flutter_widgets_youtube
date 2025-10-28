import 'package:flutter/material.dart';

/// Un widget reutilizable que muestra una fila horizontal de contenido,
/// como álbumes o listas de reproducción.
class ContentCarousel extends StatelessWidget {
  final String title;

  const ContentCarousel({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200, // Altura del carrusel
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10, // Número de elementos de ejemplo
            itemBuilder: (context, index) {
              return _CarouselItem(title: title, index: index);
            },
          ),
        ),
      ],
    );
  }
}

/// Representa una tarjeta individual dentro del carrusel.
class _CarouselItem extends StatelessWidget {
  final String title;
  final int index;
  const _CarouselItem({required this.title, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen del álbum/playlist
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(
                  'https://picsum.photos/seed/${title}_$index/200',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Título del Álbum',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Text(
            'Artista',
            style: TextStyle(color: Colors.white54),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
