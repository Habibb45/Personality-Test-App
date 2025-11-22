import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'models/personality.dart';
import 'screens/start_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const PersonalityTestApp());
}

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  bool started = false;
  int index = 0;
  Personality? result;

  final Map<Personality, int> scores = {
    Personality.Thinker: 0,
    Personality.Feeler: 0,
    Personality.Planner: 0,
    Personality.Adventurer: 0,
  };

  final Map<Personality, String> personalityMessages = {
    Personality.Feeler:
        'You are a Feeler Empathetic, warm, and guided by emotion.',
    Personality.Thinker:
        'You are a Thinker Logical, curious, and focused on ideas.',
    Personality.Planner:
        'You are a Planner Organized, strategic, and goal-oriented.',
    Personality.Adventurer:
        'You are an Adventurer Spontaneous, bold, and always exploring.',
  };

  void startTest() {
    setState(() {
      started = true;
      index = 0;
      result = null;
      scores.updateAll((key, value) => 0);
    });
  }

  void selectAnswer(Personality p) {
    scores[p] = scores[p]! + 1;
    if (index < questions.length - 1) {
      setState(() {
        index++;
      });
    } else {
      Personality? maxPersonality;
      int maxScore = -1;
      scores.forEach((personality, score) {
        if (score > maxScore) {
          maxScore = score;
          maxPersonality = personality;
        }
      });
      setState(() {
        result = maxPersonality;
      });
    }
  }

  void restart() {
    setState(() {
      started = false;
      index = 0;
      result = null;
      scores.updateAll((key, value) => 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (!started) {
      body = StartScreen(onStart: startTest);
    } else if (result == null) {
      body = QuestionScreen(
        question: questions[index],
        currentIndex: index,
        total: questions.length,
        onSelectAnswer: selectAnswer,
      );
    } else {
      body = ResultScreen(
        personality: result!,
        message: personalityMessages[result]!,
        onRestart: restart,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Personality Test')),
        body: body,
      ),
    );
  }
}
