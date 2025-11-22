import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/personality.dart';

class QuestionScreen extends StatelessWidget {
  final Question question;
  final int currentIndex;
  final int total;
  final void Function(Personality) onSelectAnswer;

  const QuestionScreen({
    super.key,
    required this.question,
    required this.currentIndex,
    required this.total,
    required this.onSelectAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Question ${currentIndex + 1} of $total',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          Text(
            question.text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          ...question.answers.map(
            (a) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => onSelectAnswer(a.personality),
                  child: Text(a.text),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
