
import 'package:flutter/material.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;

  const ExamCountBadge({
    super.key,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: const Color(0xFFD66A9A),
      child: Text(
        'Вкупно испити: $count',
        textAlign: TextAlign.center,
        style: const TextStyle(
        color: const Color(0xFFD66A9A),          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
