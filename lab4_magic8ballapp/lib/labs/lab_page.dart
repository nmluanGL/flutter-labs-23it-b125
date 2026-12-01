import 'dart:math';

import 'package:flutter/material.dart';

class BallLab extends StatefulWidget {
  const BallLab({super.key});
  @override
  State<BallLab> createState() => _BallLabState();
}

class _BallLabState extends State<BallLab> {
  static const answers = [
    'Chắc chắn rồi!',
    'Có thể lắm!',
    'Hãy thử lại sau.',
    'Đừng vội quyết định.',
    'Câu trả lời là không.',
    'Tin vào chính mình.',
  ];
  final random = Random();
  String answer = 'Hãy đặt câu hỏi';
  void shake() =>
      setState(() => answer = answers[random.nextInt(answers.length)]);
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Bạn muốn biết điều gì?', style: TextStyle(fontSize: 24)),
          const SizedBox(height: 24),
          Semantics(
            button: true,
            label: 'Lắc quả cầu',
            child: GestureDetector(
              onTap: shake,
              child: Container(
                width: 280,
                height: 280,
                padding: const EdgeInsets.all(44),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0xFF334155), Colors.black],
                  ),
                ),
                child: Center(
                  child: Text(
                    answer,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: shake, child: const Text('Lắc quả cầu')),
          const SizedBox(height: 16),
          const Text(
            'Trò chơi giải trí với câu trả lời ngẫu nhiên.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
