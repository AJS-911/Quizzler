import 'question.dart';

class QuizBrain {
  int _question_number = 0;

  List<Question> _questionBank = [
    Question(
        q: 'World War II began in 1939 with the German invasion of Poland ?',
        a: true),
    Question(
        q: 'The United States remained neutral throughout World War II ?',
        a: false),
    Question(
        q: 'The atomic bomb was dropped on the Japanese cities of Hiroshima and Nagasaki by the Soviet Union ?',
        a: false)
  ];

  void nextQuestion() {
    if (_question_number < _questionBank.length - 1) {
      _question_number = _question_number + 1;
    }
  }

  String getQuestionText() {
    return _questionBank[_question_number].questionText;
  }

  bool getAnswerText() {
    return _questionBank[_question_number].questionanswer;
  }
}
