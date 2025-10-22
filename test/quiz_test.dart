
import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

main() {
  Question q1 = Question(
      title: "Capital of France?",
      choices: ["Paris", "London", "Rome"],
      goodChoice: "Paris",
      point: 10);
  Question q2 = Question(
      title: "2 + 3 = ?", 
      choices: ["2", "4", "5"], 
      goodChoice: "5", 
      point: 20);

  late Quiz quiz;
  late Player p1, p2;
  late Submission submission;

  setUp(() {
    submission = Submission();
    quiz = Quiz(questions: [q1, q2], submission: submission);
    p1 = Player(name: "nika");
    p2 = Player(name: "alyce");
  });
  group("Single player answering the quiz:", () {
    // test('Both answers are correct(percentage answer)', () {
    //   // Do something

    //   quiz.addAnswer(Answer(question: q1, answerChoice: "Paris"));
    //   quiz.addAnswer(Answer(question: q2, answerChoice: "5"));

    //   // Check something
    //   expect(quiz.getScoreInPercentage(), equals(100));
    // });

    // test('Both answers are correct(points answer)', () {
    //   // Do something

    //   quiz.addAnswer(Answer(question: q1, answerChoice: "Paris"));
    //   quiz.addAnswer(Answer(question: q2, answerChoice: "5"));

    //   // Check something
    //   expect(quiz.getScoreInPoints(), equals(30));
    // });

    // test('One answer is correct(points and percentage answer)', () {
    //   // Do something

    //   quiz.addAnswer(Answer(question: q1, answerChoice: "Paris"));
    //   quiz.addAnswer(Answer(question: q2, answerChoice: "3"));

    //   // Check something
    //   expect(quiz.getScoreInPoints(), equals(10));
    //   expect(quiz.getScoreInPercentage(), equals(50));
    // });

    // test('Both answers are incorrect(points and percentage answer)', () {
    //   // Do something

    //   quiz.addAnswer(Answer(question: q1, answerChoice: "Phnom Penh"));
    //   quiz.addAnswer(Answer(question: q2, answerChoice: "3"));

    //   // Check something
    //   expect(quiz.getScoreInPoints(), equals(0));
    //   expect(quiz.getScoreInPercentage(), equals(0));
    // });

    group("Multiplayer", () {
      test('calculates correct scores for two players with different answers', () {
        // Do something
        p1.addAnswer(Answer(question_id: q1.id, answerChoice: "Paris"));
        p1.addAnswer(Answer(question_id: q2.id, answerChoice: "5"));

        p2.addAnswer(Answer(question_id: q1.id, answerChoice: "Phnom penh"));
        p2.addAnswer(Answer(question_id: q2.id, answerChoice: "5"));


        // Check something
        expect(p1.getScoreInPoints(quiz), equals(30));
        expect(p1.getScoreInPercentage(quiz), equals(100));

        expect(p2.getScoreInPoints(quiz), equals(20));
        expect(p2.getScoreInPercentage(quiz), equals(66));
      });

      test('Duplicated player', () {
        // Do something
        Player p3 = Player(name: "nika");
        p1.addAnswer(Answer(question_id: q1.id, answerChoice: "Paris"));
        p1.addAnswer(Answer(question_id: q2.id, answerChoice: "5"));

        p2.addAnswer(Answer(question_id: q1.id, answerChoice: "Phnom penh"));
        p2.addAnswer(Answer(question_id: q2.id, answerChoice: "5"));

        p3.addAnswer(Answer(question_id: q1.id, answerChoice: "Phnom penh"));
        p3.addAnswer(Answer(question_id: q2.id, answerChoice: "5"));

        submission.addPlayer(p1);
        submission.addPlayer(p2);
        submission.addPlayer(p3);

        int allPlayers = submission.players.length;

        expect(allPlayers, equals(2));
      });
    });      
                                 
  });
}
