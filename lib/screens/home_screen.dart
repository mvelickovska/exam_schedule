
import 'package:flutter/material.dart';
import '../models/exam.dart';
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
    const lightPink = Color(0xFFFFE4EE);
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
          ...sortedExams.map((exam) {
            final isPast = exam.dateTime.isBefore(DateTime.now());

            return Card(
              color: isPast ? Colors.grey.shade200 : Colors.white,
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ExamDetailScreen(exam: exam),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor:
                        isPast ? Colors.grey : lightPink,
                        child: Icon(
                          isPast ? Icons.check : Icons.school,
                          color: isPast ? Colors.white : rose,
                          size: 27,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exam.subject,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF9E416A),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  size: 18,
                                  color: rose,
                                ),
                                const SizedBox(width: 7),
                                Text(
                                  '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time,
                                  size: 18,
                                  color: rose,
                                ),
                                const SizedBox(width: 7),
                                Text(
                                  '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.room,
                                  size: 18,
                                  color: rose,
                                ),
                                const SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    exam.rooms.join(', '),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              isPast
                                  ? 'Завршен испит'
                                  : 'Претстоен испит',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isPast
                                    ? Colors.grey
                                    : rose,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: rose,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),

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
