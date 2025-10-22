import 'dart:convert';
import 'dart:io';

import 'package:my_first_project/domain/quiz.dart';

class QuizRepository {
  final String filePath;

  QuizRepository(this.filePath);

  Quiz readQuiz(String quiz_id) {
    final file = File(filePath);
    // read as String: read the whole json file
    final content = file.readAsStringSync();
    final List<dynamic> quizzesJson = jsonDecode(content);

    // map json to domain object
    for (var quizJson in quizzesJson) {
      if (quizJson['quiz_id'] == quiz_id) {
        var questionsJson = quizJson['questions'] as List;
        var questions = questionsJson.map((q) {
          return Question(
              id: q['id'],
              title: q['title'],
              choices: List<String>.from(q['choices']),
              goodChoice: q['goodChoice'],
              point: q['point']);
        }).toList();

        var submissionJson = quizJson['submission'];
        Submission submission = Submission(id: submissionJson['id']);
        // create an instance of quiz and add the questions
        Quiz quiz = Quiz(id: quiz_id, questions: questions, submission: submission);

        var playerJson = submissionJson['players'] as List;
        var players = playerJson.map((p) {
          var answerJson = p['answers'] as List;
          var answers = answerJson.map((a) {
            // var question = quiz.getQuestionById(a['questions_id']);
            return Answer(
              id: a['id'], 
              question_id: a['questions_id'], 
              answerChoice: a['answerChoice']);
          }).toList();
          Player player = Player(id: p['id'], name: p['name']);
          player.answers = answers;
          return player;
        }).toList();
        submission.players = players;
        return quiz;
        // var playersJson = quizJson['players'] as List;
        // // get player, and each player get their answers
        // var players = playersJson.map((p) {
        //   var answersJson = p['answers'] as List;
        //   var answers = answersJson.map((a) {
        //     var question = quiz.getQuestionById(a['questions_id']);
        //     return Answer(
        //         id: a['id'],
        //         question: question,
        //         answerChoice: a['answerChoice']);
        //   }).toList();
        //   Player player = Player(id: p['id'], name: p['name']);
        //   player.answers = answers;
        //   return player;
        // }).toList();

        // quiz.players = players;
        // return quiz;
      }
    }

    throw Exception("Quiz with ${quiz_id} is not found");
  }

  void writeQuiz(Quiz quiz) {
    final file = File(filePath);
    final content = file.readAsStringSync();
    final List<dynamic> quizzes =jsonDecode(content);

    quizzes.add(quiz.toJson());
    file.writeAsStringSync('[]');
    String updatedJsonContent = JsonEncoder.withIndent(' ').convert(quizzes);
    File(filePath).writeAsStringSync(updatedJsonContent);
  }
}
