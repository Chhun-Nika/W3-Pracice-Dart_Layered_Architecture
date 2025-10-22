import 'package:my_first_project/data/QuizRepository.dart';

import 'domain/quiz.dart';
import 'ui/quiz_console.dart';

void main() {
  print("Display quiz from JSON file");
  String filePath =
      "/Users/nikachhun/Documents/Uni/Year_3/Mobile_Development/Learning/W3-LayeredArchitecture/lab/1 - START CODE 3/lib/data/readQuiz.json";
  QuizRepository test = QuizRepository(filePath);
  try {
    Quiz quiz = test.readQuiz("qz-1");
    quiz.displayQuizFromJson();
  } catch (e) {
    print(e);
  }

  print("create new quiz: ");
  List<Question> questions = [
    Question(
        title: "Capital of Italy?",
        choices: ["Paris", "London", "Rome"],
        goodChoice: "Rome",
        point: 10),
    Question(
        title: "2 - 2 = ?",
        choices: ["0", "4", "5"],
        goodChoice: "0",
        point: 20),
  ];
  Submission submission = Submission();
  Quiz quiz = Quiz(questions: questions, submission: submission);
  QuizConsole console = QuizConsole(quiz: quiz, submission: submission);

  console.startQuiz();
}
