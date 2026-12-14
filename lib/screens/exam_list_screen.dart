
import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2026, 12, 13, 10, 0),
      rooms: ['Лаб 117'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи',
      dateTime: DateTime(2027, 1, 22, 12, 0),
      rooms: ['Лаб 200В', 'Лаб 215'],
    ),
    Exam(
      subjectName: 'Информациска безбедност',
      dateTime: DateTime(2027, 1, 25, 9, 0),
      rooms: ['Лаб 138'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2027, 1, 27, 11, 0),
      rooms: ['Лаб 138', 'Лаб 215'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 29, 10, 0),
      rooms: ['Лаб 13'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2027, 2, 2, 9, 0),
      rooms: ['Лаб 117', 'Лаб 200АБ'],
    ),
    Exam(
      subjectName: 'Структурно програмирање',
      dateTime: DateTime(2027, 2, 5, 12, 0),
      rooms: ['Лаб 13', 'Лаб 12'],
    ),
    Exam(
      subjectName: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 2, 8, 10, 0),
      rooms: ['Лаб 2'],
    ),
    Exam(
      subjectName: 'Дистрибуирани системи',
      dateTime: DateTime(2027, 2, 11, 11, 0),
      rooms: ['Лаб 215'],
    ),
    Exam(
      subjectName: 'Софтверско тестирање',
      dateTime: DateTime(2027, 2, 14, 9, 0),
      rooms: ['Лаб 117'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 223062'),
        backgroundColor: const Color(0xFFE8A0BF),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];

          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ExamDetailsScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(
        count: exams.length,
      ),
    );
  }
}
