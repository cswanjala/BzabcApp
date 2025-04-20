class AttemptsCurrentResponse {
  int? requiredPasses;
  String? attempts;
  String? passes;
  int? courseId;
  int? classroomId;
  int? lessonId;
  int? lessonInstId;
  int? latestId;
  String? metadata;
  String? lesson;
  String? description;

  AttemptsCurrentResponse(
      {this.requiredPasses,
      this.attempts,
      this.passes,
      this.courseId,
      this.classroomId,
      this.lessonId,
      this.lessonInstId,
      this.latestId,
      this.metadata,
      this.lesson,
      this.description});

  AttemptsCurrentResponse.fromJson(Map<String, dynamic> json) {
    requiredPasses = json['Required_Passes'];
    attempts = json['attempts'];
    passes = json['passes'];
    courseId = json['course_id'];
    classroomId = json['classroom_id'];
    lessonId = json['lesson_id'];
    lessonInstId = json['lesson_inst_id'];
    latestId = json['latest_id'];
    metadata = json['metadata'];
    lesson = json['lesson'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Required_Passes'] = requiredPasses;
    data['attempts'] = attempts;
    data['passes'] = passes;
    data['course_id'] = courseId;
    data['classroom_id'] = classroomId;
    data['lesson_id'] = lessonId;
    data['lesson_inst_id'] = lessonInstId;
    data['latest_id'] = latestId;
    data['metadata'] = metadata;
    data['lesson'] = lesson;
    data['description'] = description;
    return data;
  }
}
