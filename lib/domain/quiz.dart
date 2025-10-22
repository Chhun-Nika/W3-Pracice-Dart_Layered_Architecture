import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Question {
  final String question_id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int point;

  Question(
      {
      String? id,
      required this.title,
      required this.choices,
      required this.goodChoice,
      required this.point,
      }) : question_id = id ?? uuid.v4();

  Map<String, dynamic> toJson () => {
    "id" : question_id,
    "title" : title,
    "choices" : choices,
    "goodChoice" : goodChoice,
    "point" : point
  };
}

class Answer {
  final String answer_id;
  final Question question;
  final String answerChoice;

  Answer({String? id, required this.question, required this.answerChoice}) : this.answer_id = id ?? uuid.v4();

  bool isGood() {
    return this.answerChoice == question.goodChoice;
  }

  Map<String, dynamic> toJson () => {
    "id" : answer_id,
    "questions_id" : question.question_id,
    "answerChoice" : answerChoice
  };

}

class Quiz {
  final String quiz_id;
  List<Player> players = [];
  List<Question> questions;

  Quiz({String? id, required this.questions}) : this.quiz_id = id ?? uuid.v4();

  // getter for getting question and answer by id
  Question getQuestionById(String id) =>
      questions.firstWhere((question) => question.question_id == id);

  Answer getAnswerById(String id, Player player) =>
      player.answers.firstWhere((answer) => answer.answer_id == id);

  Map<String, dynamic> toJson () => {
      "quiz_id" : quiz_id,
      "questions" : questions.map((q) => q.toJson()).toList(),
      "players" : players.map((p) => p.toJson()).toList()
  };

  void addPlayer(Player player) {
    var existingPlayerIndex = this.players.indexWhere((p) => player.name == p.name);
    if (existingPlayerIndex != -1) {
      players[existingPlayerIndex] = player;
    } else {
      this.players.add(player);
    }
  }

  void displayResult() {
    for (var player in players) {
      print("Player: ${player.name}   Score: ${player.getScoreInPoints()}");
    }
  }

  void displayQuizFromJson() {
    print("Quiz: ${quiz_id}");
    for (var i = 0; i < questions.length; i++) {
      print("  - Question ${i + 1} (id: ${questions[i].question_id}) - (${questions[i].point} points)");
      print("\tchoices: ${questions[i].choices}");
      print("\t*** good choice: ${questions[i].goodChoice}");
    }
    print("---------------------------------");
    print("Players:");
    for(var i = 0; i < players.length; i++) {
      print("- Player ${i + 1} : id - ${players[i].playerId}");
      print("  name: ${players[i].name}");
      print("  answers: ");
      for (var j = 0; j < players[i].answers.length; j++) {
        print("\t> question: ${players[i].answers[j].question.title}");
        print("\t  player choice: ${players[i].answers[j].answerChoice}");
      }
      print("  Score in points: ${players[i].getScoreInPoints().toString()} points");
      print("  Score in percentage: ${players[i].getScoreInPercentage()} %\n");
    }
  }
}

class Player {
  final String playerId;
  String name;
  List<Answer> answers = [];

  Player({String? id, required this.name}) : this.playerId = id ?? uuid.v4();

  void addAnswer(Answer asnwer) {
    this.answers.add(asnwer);
  }

  int getScoreInPoints() {
    int totalScore = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalScore += answer.question.point;
      }
    }
    return totalScore;
  }
  int getScoreInPercentage() {
    int totalSCore = 0;
    for (Answer answer in answers) {
      totalSCore += answer.question.point;
    }
    return ((getScoreInPoints() / totalSCore) * 100).toInt();
  }

  Map<String, dynamic> toJson () => {
    "id" : playerId,
    "name" : name,
    "answers" : answers.map((a) => a.toJson()).toList()
  };
}
