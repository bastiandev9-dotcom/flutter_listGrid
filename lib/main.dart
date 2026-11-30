import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const FilmKuApp());
}

class FilmKuApp extends StatelessWidget {
  const FilmKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FilmKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
