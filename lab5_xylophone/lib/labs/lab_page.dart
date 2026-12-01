import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class XylophoneLab extends StatefulWidget {
  const XylophoneLab({super.key});
  @override
  State<XylophoneLab> createState() => _XylophoneLabState();
}

class _XylophoneLabState extends State<XylophoneLab> {
  final players = List.generate(7, (_) => AudioPlayer());
  bool ready = false;
  String? error;
  final colors = [
    Colors.red,
    Colors.orange,
    Colors.amber,
    Colors.green,
    Colors.cyan,
    Colors.blue,
    Colors.purple,
  ];
  final notes = [
    'Đồ • C',
    'Rê • D',
    'Mi • E',
    'Fa • F',
    'Sol • G',
    'La • A',
    'Si • B',
  ];
  @override
  void initState() {
    super.initState();
    unawaited(load());
  }

  Future<void> load() async {
    try {
      await Future.wait([
        for (var i = 0; i < 7; i++)
          players[i].setAsset('assets/audio/note${i + 1}.wav'),
      ]);
      if (mounted) setState(() => ready = true);
    } catch (_) {
      if (mounted) {
        setState(
          () => error = 'Không thể mở âm thanh. Hãy quay lại và thử lại.',
        );
      }
    }
  }

  Future<void> play(int i) async {
    try {
      await players[i].seek(Duration.zero);
      await players[i].play();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không phát được nốt nhạc.')),
        );
      }
    }
  }

  @override
  void dispose() {
    for (final p in players) {
      unawaited(p.dispose());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return Center(child: Text(error!, textAlign: TextAlign.center));
    }
    if (!ready) return const Center(child: CircularProgressIndicator());
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors[i],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => unawaited(play(i)),
                  child: SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: Text(
                        notes[i],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
