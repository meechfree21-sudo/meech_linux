import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  final double progress;
  final String title;

  const ProgressCard({
    super.key,
    required this.progress,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 10),
            Text("${(progress * 100).toStringAsFixed(0)}%"),
          ],
        ),
      ),
    );
  }
}