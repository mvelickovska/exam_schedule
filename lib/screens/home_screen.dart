
import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subject: 'Структурно програмирање',
      dateTime: DateTime(2026, 12, 10, 10, 0),
      rooms: ['Лабораторија 1', 'Лабораторија 2'],
    ),
    Exam(
      subject: 'Објектно-ориентирано програмирање',
      dateTime: DateTime(2026, 12, 12, 12, 0),
      rooms: ['Амфитеатар'],
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2027, 1, 18, 9, 0),
      rooms: ['Лабораторија 3'],
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2027, 1, 21, 11, 0),
      rooms: ['А1', 'А2'],
    ),
    Exam(
      subject: 'Алгоритми и податочни структури',
      dateTime: DateTime(2027, 1, 24, 10, 0),
      rooms: ['Амфитеатар'],
    ),
    Exam(
      subject: 'Компјутерски мрежи',
      dateTime: DateTime(2027, 1, 27, 12, 0),
      rooms: ['Лабораторија 1'],
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2027, 2, 2, 9, 0),
      rooms: ['Лабораторија 2', 'Лабораторија 3'],
    ),
    Exam(
      subject: 'Софтверско инженерство',
      dateTime: DateTime(2027, 2, 5, 10, 0),
      rooms: ['А3'],
    ),
    Exam(
      subject: 'Компјутерска графика',
      dateTime: DateTime(2027, 2, 9, 11, 0),
      rooms: ['Амфитеатар'],
    ),
    Exam(
      subject: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 2, 13, 12, 0),
      rooms: ['Лабораторија 4'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const rose = Color(0xFFD96B99);
    const backgroundPink = Color(0xFFFFF5F8);

    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      backgroundColor: backgroundPink,

      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 223013',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFE88BAF),
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...sortedExams.map(
                (exam) => ExamCard(
              exam: exam,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ExamDetailScreen(exam: exam),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          Center(
            child: Chip(
              avatar: const Icon(
                Icons.school,
                color: Colors.white,
              ),
              label: Text(
                'Вкупно испити: ${exams.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: rose,
              side: BorderSide.none,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
