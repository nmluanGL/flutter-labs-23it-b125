import 'package:flutter/material.dart';

import '../models/story_brain.dart';

class StoryLab extends StatefulWidget {
  const StoryLab({super.key});
  @override
  State<StoryLab> createState() => _StoryLabState();
}

class _StoryLabState extends State<StoryLab> {
  final brain = StoryBrain();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.forest_outlined, size: 72, color: Colors.greenAccent),
        const Text('HÀNH TRÌNH TRONG RỪNG', textAlign: TextAlign.center),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Text(
                brain.current.text,
                style: const TextStyle(fontSize: 24, height: 1.5),
              ),
            ),
          ),
        ),
        if (brain.current.ending)
          FilledButton(
            onPressed: () => setState(brain.reset),
            child: const Text('Chơi lại câu chuyện'),
          )
        else ...[
          FilledButton(
            onPressed: () => setState(() => brain.choose(true)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(brain.current.first!),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => setState(() => brain.choose(false)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(brain.current.second!),
            ),
          ),
        ],
        const SizedBox(height: 16),
      ],
    ),
  );
}
