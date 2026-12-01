import 'package:flutter/material.dart';

import 'labs/quiz_lab.dart';

void main() => runApp(const LabApp());

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Lab 6 Quizzler',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF38BDF8),
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF0B132B),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0B132B)),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: Scaffold(
      appBar: AppBar(title: const Text('Lab 6: Quizzler')),
      body: const SafeArea(child: QuizLab()),
    ),
  );
}
