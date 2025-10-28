import 'package:flutter/material.dart';
import 'package:flutter_widgets_airbnb/youtube_music_scaffold.dart';

void main() {
  runApp(const YoutubeMusicApp());
}

class YoutubeMusicApp extends StatelessWidget {
  const YoutubeMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter YouTube Music Mock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const YoutubeMusicScaffold(),
    );
  }
}
