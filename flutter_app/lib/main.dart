import 'package:flutter/material.dart';

import 'labs/basic_labs.dart';
import 'labs/quiz_lab.dart';
import 'labs/story_lab.dart';
import 'labs/bmi_lab.dart';
import 'labs/weather_lab.dart';

void main() => runApp(const LabsApp());

class LabsApp extends StatelessWidget {
  const LabsApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Flutter Labs • Nguyen Mai Luan',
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
    home: const LabMenu(),
  );
}

const labTitles = [
  'I Am Rich',
  'MiCard',
  'Dice',
  'Magic 8 Ball',
  'Xylophone',
  'Quizzler',
  'Destini',
  'BMI Calculator',
  'Clima',
];
const labDescriptions = [
  'Widget và bố cục Flutter',
  'Danh thiếp cá nhân',
  'Xúc xắc và quản lý trạng thái',
  'Quả cầu trả lời ngẫu nhiên',
  'Bảy nốt nhạc với gói âm thanh',
  'Trắc nghiệm đúng / sai',
  'Câu chuyện có nhiều lựa chọn',
  'Tính chỉ số khối cơ thể',
  'Thời tiết từ dữ liệu web',
];
const labIcons = [
  Icons.diamond_outlined,
  Icons.badge_outlined,
  Icons.casino_outlined,
  Icons.help_outline,
  Icons.piano,
  Icons.quiz_outlined,
  Icons.alt_route,
  Icons.monitor_weight_outlined,
  Icons.cloud_outlined,
];
const labPages = <Widget>[
  RichLab(),
  CardLab(),
  DiceLab(),
  BallLab(),
  XylophoneLab(),
  QuizLab(),
  StoryLab(),
  BmiLab(),
  WeatherLab(),
];

class LabMenu extends StatelessWidget {
  const LabMenu({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('FLUTTER LABS')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Học qua từng ứng dụng.',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const Text(
          'Nguyen Mai Luan  •  23IT.B125',
          style: TextStyle(color: Color(0xFF38BDF8), fontSize: 17),
        ),
        const SizedBox(height: 24),
        for (var i = 0; i < labTitles.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              leading: Icon(
                labIcons[i],
                color: const Color(0xFF38BDF8),
                size: 32,
              ),
              title: Text('Lab ${i + 1}: ${labTitles[i]}'),
              subtitle: Text(labDescriptions[i]),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => Scaffold(
                    appBar: AppBar(
                      title: Text('Lab ${i + 1}: ${labTitles[i]}'),
                    ),
                    body: SafeArea(child: labPages[i]),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
