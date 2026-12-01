import 'package:flutter/material.dart';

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
