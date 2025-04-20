// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rewards_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RewardsDetailsResponse _$RewardsDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    RewardsDetailsResponse(
      userId: json['userId'] as int,
      balance: json['balance'] as int,
      details: Details.fromJson(json['details'] as Map<String, dynamic>),
      lastUpdate: json['lastUpdate'] as String,
    );

Map<String, dynamic> _$RewardsDetailsResponseToJson(
        RewardsDetailsResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'balance': instance.balance,
      'details': instance.details,
      'lastUpdate': instance.lastUpdate,
    };

Details _$DetailsFromJson(Map<String, dynamic> json) => Details(
      gold: json['gold'] as String,
      silver: json['silver'] as String,
    );

Map<String, dynamic> _$DetailsToJson(Details instance) => <String, dynamic>{
      'gold': instance.gold,
      'silver': instance.silver,
    };
