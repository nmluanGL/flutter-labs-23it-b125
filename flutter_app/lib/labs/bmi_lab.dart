import 'package:flutter/material.dart';

import '../models/bmi_calculator.dart';

class BmiLab extends StatefulWidget {
  const BmiLab({super.key});
  @override
  State<BmiLab> createState() => _BmiLabState();
}

class _BmiLabState extends State<BmiLab> {
  double height = 170, weight = 60;
  double? result;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      const Icon(Icons.accessibility_new, size: 72, color: Color(0xFF38BDF8)),
      const SizedBox(height: 24),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                'Chiều cao: ${height.round()} cm',
                style: const TextStyle(fontSize: 22),
              ),
              Slider(
                value: height,
                min: 100,
                max: 220,
                divisions: 120,
                label: '${height.round()} cm',
                onChanged: (v) => setState(() {
                  height = v;
                  result = null;
                }),
              ),
            ],
          ),
        ),
      ),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                'Cân nặng: ${weight.round()} kg',
                style: const TextStyle(fontSize: 22),
              ),
              Slider(
                value: weight,
                min: 25,
                max: 200,
                divisions: 175,
                label: '${weight.round()} kg',
                onChanged: (v) => setState(() {
                  weight = v;
                  result = null;
                }),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      FilledButton(
        onPressed: () =>
            setState(() => result = BmiCalculator.calculate(height, weight)),
        child: const Padding(
          padding: EdgeInsets.all(14),
          child: Text('TÍNH BMI'),
        ),
      ),
      if (result != null)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            children: [
              Text(
                result!.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF38BDF8),
                ),
              ),
              Text(
                BmiCalculator.category(result!),
                style: const TextStyle(fontSize: 26),
              ),
            ],
          ),
        ),
      const SizedBox(height: 16),
      const Text(
        'Minh họa công thức BMI cho người trưởng thành. Kết quả chỉ mang tính tham khảo.',
        textAlign: TextAlign.center,
      ),
    ],
  );
}
