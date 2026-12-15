
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  String getRemainingTime() {
    final difference = exam.dateTime.difference(DateTime.now());

    if (difference.isNegative) {
      return 'Испитот е веќе завршен';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    const rose = Color(0xFFD96B99);
    const darkRose = Color(0xFF9E416A);
    const lightPink = Color(0xFFFFE4EE);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испитот'),
        backgroundColor: const Color(0xFFE88BAF),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.school,
                size: 80,
                color: rose,
              ),
            ),
            const SizedBox(height: 25),

            Text(
              exam.subject,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: darkRose,
              ),
            ),

            const Divider(height: 30),

            const Text(
              'Датум и време',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.calendar_month, color: rose),
                const SizedBox(width: 10),
                Text(
                  '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.access_time, color: rose),
                const SizedBox(width: 10),
                Text(
                  '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Простории',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            ...exam.rooms.map(
                  (room) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    const Icon(Icons.room, color: rose),
                    const SizedBox(width: 10),
                    Text(room),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              color: lightPink,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    const Icon(
                      Icons.hourglass_bottom,
                      color: rose,
                      size: 32,
                    ),
                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Преостанато време',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: darkRose,
                            ),
                          ),
                          const SizedBox(height: 6),

                          Text(
                            getRemainingTime(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: darkRose,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
