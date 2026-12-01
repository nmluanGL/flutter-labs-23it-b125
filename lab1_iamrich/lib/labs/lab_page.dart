import 'package:flutter/material.dart';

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
