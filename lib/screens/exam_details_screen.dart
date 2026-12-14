
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);

    final bool isPast = difference.isNegative;

    final int days = difference.inDays;
    final int hours = difference.inHours.remainder(24);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: const Color(0xFFE8A0BF),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subjectName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),

            Row(
              children: [
                const Icon(Icons.calendar_today, color: const Color(0xFFD66A9A),),
                const SizedBox(width: 10),
                Text(
                  '${exam.dateTime.day}.'
                  '${exam.dateTime.month}.'
                  '${exam.dateTime.year}',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                const Icon(Icons.access_time, color: const Color(0xFFD66A9A),),
                const SizedBox(width: 10),
                Text(
                  '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
                  '${exam.dateTime.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.room, color: const Color(0xFFD66A9A),),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    exam.rooms.join(', '),
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isPast
                    ? Colors.grey.shade200
                    : Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    isPast
                        ? 'Испитот е поминат'
                        : 'Преостанато време до испитот',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (!isPast)
                    Text(
                      '$days дена, $hours часа',
                      style: const TextStyle(
                        fontSize: 22,
                        color: const Color(0xFFD66A9A),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
