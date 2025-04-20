abstract class QuestionInstance {
  final String typeId = "none";
  final String questionId;
  final int points;
  final int timer;
  String? keyboard;
  int iteration = 0;

  QuestionInstance(
    this.questionId,
    this.points,
    this.timer,
  );

  /// checks if the answer is empty
  bool checkAnswer(String answer);
}
