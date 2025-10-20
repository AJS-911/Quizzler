import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'question.dart';
import 'quiz_brain.dart';

void main() {
  runApp(Quizzler());
}

class Quizzler extends StatefulWidget {
  const Quizzler({super.key});

  @override
  State<Quizzler> createState() => _QuizzlerState();
}

class _QuizzlerState extends State<Quizzler> {
  List<Widget> score_keeper = [];

  void checkAnswer(bool userPickedAnswer){

    bool correctAnswer = quizBrain.getAnswerText();
    setState(() {
      quizBrain.nextQuestion();
      if (correctAnswer == userPickedAnswer) {
        score_keeper
            .add(Icon(Icons.check, color: Colors.green));
      }
      if (correctAnswer != userPickedAnswer) {
        score_keeper.add(
          Icon(Icons.close, color: Colors.red),
        );
      }
    });
  }

  QuizBrain quizBrain = QuizBrain();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            verticalDirection: VerticalDirection.up,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: score_keeper,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(50, 1, 50, 40),
                child: TextButton(
                  onPressed: () {
                    checkAnswer(false);
                  },
                  child: Card(
                    color: Colors.red,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                        child: Text(
                          'False',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: TextButton(
                  onPressed: () {
                    checkAnswer(true);
                  },
                  child: Card(
                    color: Colors.green,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                        child: Text(
                          'True',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Center(
                    child: Text(
                      quizBrain.getQuestionText(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// var q1 = 'World War II began in 1939 with the German invasion of Poland ?';
// var q2 = 'The United States remained neutral throughout World War II ?';
// var q3 = 'The atomic bomb was dropped on the Japanese cities of Hiroshima and Nagasaki by the Soviet Union ?';
// var q4 = 'The D-Day invasion involved Allied forces landing on the beaches of Normandy, France ?';
// var q5 = 'The Holocaust was a systematic genocide of Jews by Nazi Germany during World War II ?';
//
// bool a1 = true;
// bool a2 = false;
// bool a3 = false;
// bool a4 = true;
// bool a5 = true;
