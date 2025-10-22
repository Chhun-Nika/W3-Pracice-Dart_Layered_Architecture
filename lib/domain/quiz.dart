import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int point;

  Question({
    String? id,
    required this.title,
    required this.choices,
    required this.goodChoice,
    required this.point,
  }) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "choices": choices,
        "goodChoice": goodChoice,
        "point": point
      };
}

class Answer {
  final String id;
  // final Question question;
  final String question_id;
  final String answerChoice;

  Answer({String? id, required this.question_id, required this.answerChoice})
      : this.id = id ?? uuid.v4();

  bool isGood(Quiz quiz) {
    var question = quiz.getQuestionById(question_id);
    return this.answerChoice == question.goodChoice;
  }

  Map<String, dynamic> toJson() =>
      {"id": id, "questions_id": question_id, "answerChoice": answerChoice};
}

class Quiz {
  final String quiz_id;
  final Submission submission;
  final List<Question> questions;

  Quiz({String? id, required this.questions, required this.submission})
      : this.quiz_id = id ?? uuid.v4();

  // getter for getting question and answer by id
  Question getQuestionById(String id) =>
      questions.firstWhere((question) => question.id == id);

  Answer getAnswerById(String id, Player player) =>
      player.answers.firstWhere((answer) => answer.id == id);

  Map<String, dynamic> toJson() => {
        "quiz_id": quiz_id,
        "questions": questions.map((q) => q.toJson()).toList(),
        "submission": submission.toJson()
      };

  void displayQuiz() {
    print("Quiz: ${quiz_id}");
    for (var i = 0; i < questions.length; i++) {
      print(
          "  - Question ${i + 1} (id: ${questions[i].id}) - (${questions[i].point} points)");
      print("\tchoices: ${questions[i].choices}");
      print("\t*** good choice: ${questions[i].goodChoice}");
    }
    print("---------------------------------");
    print("Players:");
    for (var i = 0; i < submission.players.length; i++) {
      print("- Player ${i + 1} : id - ${submission.players[i].playerId}");
      print("  name: ${submission.players[i].name}");
      print("  answers: ");
      for (var a in submission.players[i].answers) {
        var question = getQuestionById(a.question_id);
        print("\t> question: ${question.title}");
        print("\t  player choice: ${a.answerChoice}");
      }
      print(
          "  Score in points: ${submission.players[i].getScoreInPoints(this)} points");
      print(
          "  Score in percentage: ${submission.players[i].getScoreInPercentage(this)} %\n");
    }
  }
}

class Player {
  final String playerId;
  final String name;
  List<Answer> answers = [];

  Player({String? id, required this.name}) : this.playerId = id ?? uuid.v4();

  void addAnswer(Answer asnwer) {
    this.answers.add(asnwer);
  }

  int getScoreInPoints(Quiz quiz) {
    int totalScore = 0;
    for (Answer answer in answers) {
      if (answer.isGood(quiz)) {
        totalScore += quiz.getQuestionById(answer.question_id).point;
      }
    }
    return totalScore;
  }

  int getScoreInPercentage(Quiz quiz) {
    int totalSCore = 0;
    for (Answer answer in answers) {
      totalSCore += quiz.getQuestionById(answer.question_id).point;
    }
    return ((getScoreInPoints(quiz) / totalSCore) * 100).toInt();
  }

  Map<String, dynamic> toJson() => {
        "id": playerId,
        "name": name,
        "answers": answers.map((a) => a.toJson()).toList()
      };
}

class Submission {
  final String submission_id;
  List<Player> players = [];

  Submission({String? id}) : this.submission_id = id ?? uuid.v4();

  void addPlayer(Player player) {
    var existingPlayerIndex =
        this.players.indexWhere((p) => player.name == p.name);
    if (existingPlayerIndex != -1) {
      players[existingPlayerIndex] = player;
    } else {
      this.players.add(player);
    }
  }

  void displayResult(Quiz quiz) {
    for (var p in players) {
      print(
          "${p.name}, your score in percentage: ${p.getScoreInPercentage(quiz)} %");
      print(
          "${p.name}, your score in points: ${p.getScoreInPercentage(quiz)} points");
    }
  }

  Map<String, dynamic> toJson() =>
      {"id": submission_id, "players": players.map((p) => p.toJson()).toList()};
}
