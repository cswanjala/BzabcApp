/// Mistake
/// A list of Mistake instances is accumulated as the child submits
/// incorrect answers. These are sent to the server when the quiz ends.
class Mistake {
  String questionId;
  String answer;

  Mistake(this.questionId, this.answer);

  Map<String, dynamic> toJson() => {questionId: answer};
}
