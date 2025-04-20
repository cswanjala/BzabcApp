// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_progress_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentProgressResponse _$StudentProgressResponseFromJson(
        Map<String, dynamic> json) =>
    StudentProgressResponse(
      userId: json['user_id'] as int,
      classroomId: json['classroom_id'] as int,
      lesssonId: json['lesson_id'] as int,
      nextLessonId: json['next_lesson_id'] as int,
      pass: json['pass'] as bool,
      passWeight: json['pass_weight'] as int,
      max: json['max'] as int,
      score: json['score'] as int,
      status: json['status'] as int,
      retake: json['retake'] as int,
      attempts: (json['attempts'] as List<dynamic>)
          .map((e) => Attempts.fromJson(e as Map<String, dynamic>))
          .toList(),
      points: Points.fromJson(json['points'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StudentProgressResponseToJson(
        StudentProgressResponse instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'classroom_id': instance.classroomId,
      'lesson_id': instance.lesssonId,
      'next_lesson_id': instance.nextLessonId,
      'pass': instance.pass,
      'pass_weight': instance.passWeight,
      'max': instance.max,
      'score': instance.score,
      'status': instance.status,
      'retake': instance.retake,
      'attempts': instance.attempts,
      'points': instance.points,
    };

Attempts _$AttemptsFromJson(Map<String, dynamic> json) => Attempts(
      attemptNo: json['attempt_no'] as int,
      status: json['status'] as int,
    );


Points _$PointsFromJson(Map<String, dynamic> json) => Points(
      previous: json['previous'] == null
          ? null
          : Previous.fromJson(json['previous'] as Map<String, dynamic>),
      current: json['current'] == null
          ? null
          : Previous.fromJson(json['current'] as Map<String, dynamic>),
      earned: (json['earned'] as List<dynamic>?)
          ?.map((e) => Earned.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PointsToJson(Points instance) => <String, dynamic>{
      'previous': instance.previous,
      'current': instance.current,
      'earned': instance.earned,
    };

Previous _$PreviousFromJson(Map<String, dynamic> json) => Previous(
      lifetime: json['lifetime'] as int?,
      bz: json['bz'] as int?,
      wallet: json['wallet'] as int?,
    );

Map<String, dynamic> _$PreviousToJson(Previous instance) => <String, dynamic>{
      'lifetime': instance.lifetime,
      'bz': instance.bz,
      'wallet': instance.wallet,
    };

Earned _$EarnedFromJson(Map<String, dynamic> json) => Earned(
      name: json['name'] as String?,
      code: json['code'] as String?,
      amount: json['amount'] as int?,
    );

Map<String, dynamic> _$EarnedToJson(Earned instance) => <String, dynamic>{
      'name': instance.name,
      'code': instance.code,
      'amount': instance.amount,
    };
