import 'dart:io';
import 'package:my_first_project/data/QuizRepository.dart';

import '../domain/quiz.dart';

class QuizConsole {
  // Quiz quiz;
  Quiz quiz;
  Submission submission;

  QuizConsole({required this.quiz, required this.submission});
  String filePath =
      "/Users/nikachhun/Documents/Uni/Year_3/Mobile_Development/Learning/W3-LayeredArchitecture/lab/1 - START CODE 3/lib/data/readQuiz.json";

  void startQuiz() {
    // multiple players
    print('--- Welcome to the Quiz ---\n');
    String? playerName;
    do {
      stdout.write("Your name: ");
      playerName = stdin.readLineSync();

      // if user does not input name, end the program.
      if (playerName == null || playerName.trim().isEmpty) {
        break;
      }

      Player player =
          Player(name: playerName.trim());

      // create a new player

      // display question and ask for answer from user.
      for (var question in quiz.questions) {
        print('Question: ${question.title} - (${question.point} points)');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        // Check for null input
        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(question_id: question.id, answerChoice: userInput);
          player.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }
        print('');
      }
      submission.addPlayer(player);

      print("${playerName}, your score in percentage: ${player.getScoreInPercentage(quiz)} %");
      print("${playerName}, your score in points: ${player.getScoreInPercentage(quiz)} points");

    } while (true);

    submission.displayResult(quiz);

    QuizRepository test = QuizRepository(filePath);
    test.writeQuiz(quiz);

    // int score = quiz.getScoreInPercentage();
    // int point = quiz.getScoreInPoints();
    // print('--- Quiz Finished ---');
    // print('Your score in percentage: $score % ');
    // print('Your score in points: $point points');

    // single player
    // print('--- Welcome to the Quiz ---\n');

    // for (var question in quiz.questions) {
    //   print('Question: ${question.title}');
    //   print('Choices: ${question.choices}');
    //   stdout.write('Your answer: ');
    //   String? userInput = stdin.readLineSync();

    //   // Check for null input
    //   if (userInput != null && userInput.isNotEmpty) {
    //     Answer answer = Answer(question: question, answerChoice: userInput);
    //     quiz.addAnswer(answer);
    //   } else {
    //     print('No answer entered. Skipping question.');
    //   }

    //   print('');
    // }

    // int score = quiz.getScoreInPercentage();
    // print('--- Quiz Finished ---');
    // print('Your score: $score % correct');
  }
}
