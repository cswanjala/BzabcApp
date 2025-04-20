import 'package:bzabcflutter/app/data/model/questiontype/attempt_response.dart';

class LessonResponse {
  LessonResponse({
    this.lessonId,
    this.lessonName,
    this.lessonDescription,
    this.attempts,
  });

  int? lessonId;
  String? lessonName;
  String? lessonDescription;
  List<AttemptResponse>? attempts;
  LessonResponse.fromJson(Map<String, dynamic> json) {
    lessonId = json['lesson_id'];
    lessonName = json['lesson_name'];
    lessonDescription = json['lesson_description'];
    if (json['attempts'] != null) {
      attempts = [];
      json['attempts'].forEach((v) {
        attempts!.add(AttemptResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lesson_id'] = lessonId;
    data['lesson_name'] = lessonName;
    data['lesson_description'] = lessonDescription;
    if (attempts != null) {
      data['attempts'] = attempts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
