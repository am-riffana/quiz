import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 192, 179, 174),
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Widget> scoreKeeper = [];

  List<String> questions = [
    'The Taj Mahal is located in India',
    'Russia is the largest country in the world by land area',
    'Jupiter is the largest planet in the solar system',
    'William Shakespeare wrote more than 100 plays',
    'The Atlantic Ocean is the deepest ocean in the world',
  ];

  List<bool> answers = [
    true,
    true,
    true,
    false,
    false,
  ];

  int questionNumber = 0;

  void checkAnswer(bool userAnswer) {
    bool correctAnswer = answers[questionNumber];

    setState(() {
      if (userAnswer == correctAnswer) {
        scoreKeeper.add(
          const Icon(Icons.done, color: Color.fromARGB(255, 105, 183, 108)),
        );
      } else {
        scoreKeeper.add(
          const Icon(Icons.close, color: Colors.red),
        );
      }

      if (questionNumber < questions.length - 1) {
        questionNumber++;
      } else {
        questionNumber = 0;
        scoreKeeper.clear();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Quiz Finished! Restarting...'),
          ),
        );
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // QUESTION
        Padding(
          padding:  EdgeInsets.all(20),
          child: Text(
            questions[questionNumber],
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 25,
            ),
          ),
        ),
        Padding(
          padding:  EdgeInsets.all(20),
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 39, 123, 8),
            ),
            onPressed: () {
              checkAnswer(true);
            },
            child:  Text(
              'True',
              style: TextStyle(color: const Color.fromARGB(255, 255, 231, 231), fontSize: 20),
            ),
          ),
        ),
         SizedBox(height: 10),
        Padding(
          padding:  EdgeInsets.all(20),
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 159, 14, 14),
            ),
            onPressed: () {
              checkAnswer(false);
            },
            child:  Text(
              'False',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
        // SCORE ROW
        Row(
          children: scoreKeeper,
        ),
      ],
    );
  }
}