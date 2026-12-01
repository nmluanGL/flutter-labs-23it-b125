import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class RichLab extends StatelessWidget {
  const RichLab({super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.diamond, size: 180, color: Color(0xFF67E8F9)),
          const SizedBox(height: 24),
          Text(
            'I AM RICH',
            style: Theme.of(context).textTheme.headlineLarge
                ?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 5),
          ),
          const SizedBox(height: 12),
          const Text('Giàu kiến thức, vững tương lai.'),
          const SizedBox(height: 32),
          const Text('Nguyen Mai Luan • 23IT.B125'),
        ],
      ),
    ),
  );
}

class CardLab extends StatelessWidget {
  const CardLab({super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(
            radius: 58,
            child: Text('ML', style: TextStyle(fontSize: 40)),
          ),
          const SizedBox(height: 24),
          const Text(
            'Nguyen Mai Luan',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const Text(
            'SINH VIÊN • FLUTTER DEVELOPER',
            textAlign: TextAlign.center,
            style: TextStyle(letterSpacing: 2, color: Color(0xFF38BDF8)),
          ),
          const Divider(height: 40),
          const Card(
            child: ListTile(
              leading: Icon(Icons.school_outlined),
              title: Text('23IT.B125'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.code),
              title: Text('github.com/nmluanGL'),
            ),
          ),
        ],
      ),
    ),
  );
}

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
