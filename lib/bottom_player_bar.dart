import 'package:flutter/material.dart';

/// La barra de reproducción fija en la parte inferior.
class BottomPlayerBar extends StatelessWidget {
  const BottomPlayerBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      color: const Color(0xFF121212), // Un negro ligeramente más claro
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Información de la canción
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                color: Colors.grey[800],
                child: const Icon(Icons.music_note, color: Colors.white70),
              ),
              const SizedBox(width: 12),
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Título de la Canción',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Nombre del Artista',
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ],
          ),

          // Controles de reproducción
          const Row(
            children: [
              Icon(Icons.skip_previous, color: Colors.white, size: 32),
              SizedBox(width: 20),
              Icon(Icons.play_circle_fill, color: Colors.white, size: 48),
              SizedBox(width: 20),
              Icon(Icons.skip_next, color: Colors.white, size: 32),
            ],
          ),

          // Controles de volumen y otros
          Row(
            children: [
              const Icon(Icons.volume_up, color: Colors.white70),
              const SizedBox(width: 8),
              SizedBox(
                width: 100,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 2.0,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 6.0,
                    ),
                  ),
                  child: Slider(
                    value: 0.7,
                    onChanged: (value) {},
                    activeColor: Colors.white,
                    inactiveColor: Colors.white30,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
