import 'package:flutter/material.dart';

import '../models/quiz_brain.dart';

class QuizLab extends StatefulWidget {
  const QuizLab({super.key});
  @override
  State<QuizLab> createState() => _QuizLabState();
}

class _QuizLabState extends State<QuizLab> {
  final brain = QuizBrain();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(
          value: brain.index / QuizBrain.questions.length,
        ),
        const SizedBox(height: 16),
        Text(
          brain.finished
              ? 'Hoàn thành!'
              : 'Câu ${brain.index + 1} / ${QuizBrain.questions.length}',
        ),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Text(
                brain.finished
                    ? 'Bạn trả lời đúng ${brain.score}/${QuizBrain.questions.length} câu.'
                    : brain.current.text,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28),
              ),
            ),
          ),
        ),
        if (brain.finished)
          FilledButton(
            onPressed: () => setState(brain.reset),
            child: const Text('Làm lại'),
          )
        else ...[
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () => setState(() => brain.answer(true)),
            child: const Padding(
              padding: EdgeInsets.all(12),
              child: Text('ĐÚNG'),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => setState(() => brain.answer(false)),
            child: const Padding(
              padding: EdgeInsets.all(12),
              child: Text('SAI'),
            ),
          ),
        ],
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          children: [
            for (final correct in brain.results)
              Icon(
                correct ? Icons.check_circle : Icons.cancel,
                color: correct ? Colors.greenAccent : Colors.redAccent,
              ),
          ],
        ),
      ],
    ),
  );
}
