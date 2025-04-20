// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscriptions_enrollments_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionEnrollmentsResponse _$SubscriptionEnrollmentsResponseFromJson(
        Map<String, dynamic> json) =>
    SubscriptionEnrollmentsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => SubscriptionEnrollmentResponse.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubscriptionEnrollmentsResponseToJson(
        SubscriptionEnrollmentsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

SubscriptionEnrollmentResponse _$SubscriptionEnrollmentResponseFromJson(
        Map<String, dynamic> json) =>
    SubscriptionEnrollmentResponse(
      id: json['id'] as int?,
      subscriptionId: json['subscriptionId'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      price: json['price'] as String?,
      currency: json['currency'] as String?,
      period: json['period'] as String?,
      paymentType: json['paymentType'] as String?,
      allowedCourses: json['allowedCourses'] as int?,
      allowedStudents: json['allowedStudents'] as int?,
      assigned: (json['assigned'] as List<dynamic>?)
              ?.map((e) => Assigned.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      isMobile: json['isMobile'] as bool?,
      isActive: json['isActive'] as bool?,
      isGift: json['isGift'] as bool?,
      isFree: json['isFree'] as bool?,
      expiredAt: json['expiredAt'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$SubscriptionEnrollmentResponseToJson(
        SubscriptionEnrollmentResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subscriptionId': instance.subscriptionId,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'currency': instance.currency,
      'period': instance.period,
      'paymentType': instance.paymentType,
      'allowedCourses': instance.allowedCourses,
      'allowedStudents': instance.allowedStudents,
      'assigned': instance.assigned,
      'isMobile': instance.isMobile,
      'isActive': instance.isActive,
      'isGift': instance.isGift,
      'isFree': instance.isFree,
      'expiredAt': instance.expiredAt,
      'createdAt': instance.createdAt,
    };

Assigned _$AssignedFromJson(Map<String, dynamic> json) => Assigned(
      id: json['id'] as int,
      username: json['username'] as String?,
      name: json['name'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'],
      avatar: json['avatar'] as String?,
      avatarSmall: json['avatarSmall'] as String?,
      autoguide: json['autoguide'],
      enrollments: (json['enrollments'] as List<dynamic>?)
              ?.map((e) => Enrollments.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$AssignedToJson(Assigned instance) => <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
      'autoguide': instance.autoguide,
      'enrollments': instance.enrollments,
    };

Enrollments _$EnrollmentsFromJson(Map<String, dynamic> json) => Enrollments(
      id: json['id'] as int?,
      userSubscriptionId: json['userSubscriptionId'] as int?,
      autoguide: json['autoguide'],
      classroomId: json['classroomId'] as int?,
      classroomName: json['classroomName'] as String?,
      courseId: json['courseId'] as int?,
      courseTitle: json['courseTitle'] as String?,
      courseDescription: json['courseDescription'] as String?,
      courseAvatar: json['courseAvatar'] as String?,
      isExam: json['isExam'] as int?,
      isPremium: json['isPremium'] as int?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$EnrollmentsToJson(Enrollments instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userSubscriptionId': instance.userSubscriptionId,
      'autoguide': instance.autoguide,
      'classroomId': instance.classroomId,
      'classroomName': instance.classroomName,
      'courseId': instance.courseId,
      'courseTitle': instance.courseTitle,
      'courseDescription': instance.courseDescription,
      'courseAvatar': instance.courseAvatar,
      'isExam': instance.isExam,
      'isPremium': instance.isPremium,
      'createdAt': instance.createdAt,
    };
