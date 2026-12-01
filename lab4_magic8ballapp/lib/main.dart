import 'package:flutter/material.dart';

import 'labs/lab_page.dart';

void main() => runApp(const LabApp());

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Lab 4 Magic 8 Ball',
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
      appBar: AppBar(title: const Text('Lab 4: Magic 8 Ball')),
      body: const SafeArea(child: BallLab()),
    ),
  );
}
