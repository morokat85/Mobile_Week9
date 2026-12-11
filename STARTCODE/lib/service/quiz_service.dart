import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;
  List<String> playerAnswer = [];

  QuizService() {
    _createQuestion();
  }

  void addAnswer(String answer) {
    playerAnswer.add(answer);
  }

  int calculateScore(){
    int score = 0;

    for(int i = 0; i < quiz.questions.length; i++ ){
      if (playerAnswer[i] == quiz.questions[i].goodAnswer){
        score += 5;
      }
      }
      return score;
  }

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);

    
  }
}
