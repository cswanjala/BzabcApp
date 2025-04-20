// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscriptions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionsResponse _$SubscriptionsResponseFromJson(
        Map<String, dynamic> json) =>
    SubscriptionsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => SubscriptionResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubscriptionsResponseToJson(
        SubscriptionsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

SubscriptionResponse _$SubscriptionResponseFromJson(
        Map<String, dynamic> json) =>
    SubscriptionResponse(
      id: json['id'] as int,
      title: json['title'] as String,
      priceMonthly: json['priceMonthly'] as String,
      priceYearly: json['priceYearly'] as String,
      discount: json['discount'] as int?,
      bonuses: json['bonuses'] as String?,
      currency: json['currency'] as String,
      appleIdMonthly: json['appleIdMonthly'] as String,
      appleIdYearly: json['appleIdYearly'] as String,
      googleIdMonthly: json['googleIdMonthly'] as String,
      googleIdYearly: json['googleIdYearly'] as String,
      allowedCourses: json['allowedCourses'] as int,
      allowedStudents: json['allowedStudents'] as int,
      trialDays: (json['trialDays'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as int),
      ),
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$SubscriptionResponseToJson(
        SubscriptionResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'priceMonthly': instance.priceMonthly,
      'priceYearly': instance.priceYearly,
      'discount': instance.discount,
      'bonuses': instance.bonuses,
      'currency': instance.currency,
      'appleIdMonthly': instance.appleIdMonthly,
      'appleIdYearly': instance.appleIdYearly,
      'googleIdMonthly': instance.googleIdMonthly,
      'googleIdYearly': instance.googleIdYearly,
      'allowedCourses': instance.allowedCourses,
      'allowedStudents': instance.allowedStudents,
      'trialDays': instance.trialDays,
      'createdAt': instance.createdAt,
    };
