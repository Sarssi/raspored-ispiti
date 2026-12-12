import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  final Exam exam;

  String _formatDate(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year}';
  }

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final Duration diff = exam.dateTime.difference(DateTime.now());
    final bool isPast = exam.dateTime.isBefore(DateTime.now());
    final String remainingText = isPast
        ? 'Испитот е веќе поминат'
        : '${diff.inDays} дена, ${diff.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exam.subjectName,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today),
                      const SizedBox(width: 12),
                      Text('Датум: ${_formatDate(exam.dateTime)}'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.access_time),
                      const SizedBox(width: 12),
                      Text('Време: ${_formatTime(exam.dateTime)}'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.room),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Простории:'),
                            const SizedBox(height: 4),
                            for (final String room in exam.rooms)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 3),
                                child: Text('- $room'),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: isPast ? Colors.grey.shade200 : Colors.green.shade50,
            child: ListTile(
              leading: Icon(
                isPast ? Icons.event_busy : Icons.timer,
                color: isPast ? Colors.grey.shade700 : Colors.green.shade700,
              ),
              title: Text(
                remainingText,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isPast ? Colors.grey.shade700 : Colors.green.shade800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
