
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const rose = Color(0xFFD96B99);
    const lightPink = Color(0xFFFFE4EE);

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
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: isPast ? Colors.grey : lightPink,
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
                          child: Text(exam.rooms.join(', ')),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      isPast ? 'Завршен испит' : 'Претстоен испит',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isPast ? Colors.grey : rose,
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
  }
}
