import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<Exam> _exams = [
    Exam(
      subjectName: 'Математика I',
      dateTime: DateTime(2025, 10, 8, 9, 0),
      rooms: const ['АМФ 1', 'АМФ 2'],
    ),
    Exam(
      subjectName: 'Програмирање',
      dateTime: DateTime(2025, 11, 12, 10, 30),
      rooms: const ['Лабораторија 2', 'Лабораторија 4'],
    ),
    Exam(
      subjectName: 'Структури на податоци',
      dateTime: DateTime(2026, 1, 20, 12, 0),
      rooms: const ['Б1', 'Б2'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2026, 4, 15, 9, 30),
      rooms: const ['T-3', 'T-4'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2026, 9, 18, 11, 0),
      rooms: const ['АМФ 3'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи',
      dateTime: DateTime(2027, 1, 9, 10, 0),
      rooms: const ['Б3', 'Б4'],
    ),
    Exam(
      subjectName: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 1, 21, 13, 0),
      rooms: const ['АМФ 1'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2027, 2, 5, 9, 0),
      rooms: const ['T-1', 'T-2'],
    ),
    Exam(
      subjectName: 'Web програмирање',
      dateTime: DateTime(2027, 2, 18, 11, 30),
      rooms: const ['Лабораторија 1', 'Лабораторија 3'],
    ),
    Exam(
      subjectName: 'Безбедност на информации',
      dateTime: DateTime(2027, 3, 4, 12, 0),
      rooms: const ['АМФ 2'],
    ),
    Exam(
      subjectName: 'Мобилни апликации',
      dateTime: DateTime(2027, 3, 24, 10, 0),
      rooms: const ['Лабораторија 5'],
    ),
    Exam(
      subjectName: 'Дистрибуирани системи',
      dateTime: DateTime(2027, 4, 12, 14, 0),
      rooms: const ['АМФ 4', 'Б1'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List<Exam>.from(_exams);
    sortedExams.sort((Exam a, Exam b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 221168'),
      ),
      body: ListView.builder(
        itemCount: sortedExams.length,
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        itemBuilder: (BuildContext context, int index) {
          final Exam exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => ExamDetailScreen(
                    exam: exam,
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(12, 6, 12, 12),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.indigo,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Вкупно испити: ${sortedExams.length}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
