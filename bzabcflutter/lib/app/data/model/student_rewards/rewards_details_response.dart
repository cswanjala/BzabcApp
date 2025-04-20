import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'rewards_details_response.g.dart';

@JsonSerializable()
class RewardsDetailsResponse extends Data {
  RewardsDetailsResponse({
    required this.userId,
    required this.balance,
    required this.details,
    required this.lastUpdate,
  });
  late final int userId;
  late final int balance;
  late final Details details;
  late final String lastUpdate;

  factory RewardsDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$RewardsDetailsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RewardsDetailsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    balance = json['balance'];
    details = Details.fromJson(json['details']);
    lastUpdate = json['lastUpdate'];
  }
}

@JsonSerializable()
class Details {
  Details({
    required this.gold,
    required this.silver,
  });
  late final String gold;
  late final String silver;

  factory Details.fromJson(Map<String, dynamic> json) =>
      _$DetailsFromJson(json);

  Map<String, dynamic> toJson() => _$DetailsToJson(this);
}
