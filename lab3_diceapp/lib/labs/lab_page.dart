import 'dart:math';

import 'package:flutter/material.dart';

class DiceLab extends StatefulWidget {
  const DiceLab({super.key});
  @override
  State<DiceLab> createState() => _DiceLabState();
}

class _DiceLabState extends State<DiceLab> {
  final random = Random();
  int left = 1, right = 1, rolls = 0;
  void roll() => setState(() {
    left = random.nextInt(6) + 1;
    right = random.nextInt(6) + 1;
    rolls++;
  });
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Chạm để gieo xúc xắc', style: TextStyle(fontSize: 22)),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final value in [left, right])
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Semantics(
                      label: 'Xúc xắc $value',
                      child: FilledButton(
                        onPressed: roll,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.all(20),
                        ),
                        child: Text(
                          ['⚀', '⚁', '⚂', '⚃', '⚄', '⚅'][value - 1],
                          style: const TextStyle(fontSize: 74),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Text('Tổng: ${left + right}', style: const TextStyle(fontSize: 28)),
          Text('Số lần gieo: $rolls'),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: roll,
            icon: const Icon(Icons.refresh),
            label: const Text('Gieo xúc xắc'),
          ),
        ],
      ),
    ),
  );
}
