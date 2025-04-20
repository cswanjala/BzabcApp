import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'subscriptions_enrollments_response.g.dart';

@JsonSerializable()
class SubscriptionEnrollmentsResponse extends Data {
  final List<SubscriptionEnrollmentResponse> data;

  SubscriptionEnrollmentsResponse({required this.data});

  factory SubscriptionEnrollmentsResponse.fromJson(dynamic json) =>
      _$SubscriptionEnrollmentsResponseFromJson(json);
  @override
  fromJson(dynamic json) => _$SubscriptionEnrollmentsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() =>
      _$SubscriptionEnrollmentsResponseToJson(this);
}

@JsonSerializable()
class SubscriptionEnrollmentResponse {
  int? id;
  int? subscriptionId;
  String? title;
  String? description;
  String? price;
  String? currency;
  String? period;
  String? paymentType;
  int? allowedCourses;
  int? allowedStudents;
  @JsonKey(defaultValue: <Assigned>[])
  List<Assigned> assigned;
  bool? isMobile;
  bool? isActive;
  bool? isGift;
  bool? isFree;
  String? expiredAt;
  String? createdAt;

  SubscriptionEnrollmentResponse(
      {this.id,
      this.subscriptionId,
      this.title,
      this.description,
      this.price,
      this.currency,
      this.period,
      this.paymentType,
      this.allowedCourses,
      this.allowedStudents,
      required this.assigned,
      this.isMobile,
      this.isActive,
      this.isGift,
      this.isFree,
      this.expiredAt,
      this.createdAt});

  factory SubscriptionEnrollmentResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionEnrollmentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionEnrollmentResponseToJson(this);
}

@JsonSerializable()
class Assigned {
  int id;
  String? username;
  String? name;
  String? firstName;
  String? lastName;
  dynamic email;
  String? avatar;
  String? avatarSmall;
  dynamic autoguide;
  @JsonKey(defaultValue: <Enrollments>[])
  List<Enrollments> enrollments;

  Assigned(
      {required this.id,
      this.username,
      this.name,
      this.firstName,
      this.lastName,
      this.email,
      this.avatar,
      this.avatarSmall,
      this.autoguide,
      required this.enrollments});

  bool get isAutoguide {
    return (autoguide is bool) ? autoguide : autoguide == 1;
  }

  factory Assigned.fromJson(Map<String, dynamic> json) =>
      _$AssignedFromJson(json);

  bool get isParentStudent {
    return username!.contains('@') && username!.contains('+');
  }

  Map<String, dynamic> toJson() => _$AssignedToJson(this);
}

@JsonSerializable()
class Enrollments {
  int? id;
  int? userSubscriptionId;
  dynamic autoguide;
  int? classroomId;
  String? classroomName;
  int? courseId;
  String? courseTitle;
  String? courseDescription;
  String? courseAvatar;
  int? isExam;
  int? isPremium;
  String? createdAt;

  Enrollments(
      {this.id,
      this.userSubscriptionId,
      this.autoguide,
      this.classroomId,
      this.classroomName,
      this.courseId,
      this.courseTitle,
      this.courseDescription,
      this.courseAvatar,
      this.isExam,
      this.isPremium,
      this.createdAt});

  factory Enrollments.fromJson(Map<String, dynamic> json) =>
      _$EnrollmentsFromJson(json);

  Map<String, dynamic> toJson() => _$EnrollmentsToJson(this);
}
