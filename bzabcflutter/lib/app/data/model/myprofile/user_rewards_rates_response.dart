import 'package:bzabcflutter/app/core/model/base_response.dart';

class UserRewardsRatesResponse extends Data {
  UserRewardsRatesResponse({
    required this.items,
  });

  final List<UserRewardsRate> items;

  factory UserRewardsRatesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as List<dynamic>;
    final points = data.map((e) => UserRewardsRate.fromJson(e)).toList();
    return UserRewardsRatesResponse(items: points);
  }

  @override
  fromJson(Map<String, dynamic> json) =>
      UserRewardsRatesResponse.fromJson(json);

  @override
  toJson() {
<<<<<<< HEAD
    //
=======
    // : implement toJson
>>>>>>> review
    throw UnimplementedError();
  }
}

class UserRewardsRate {
  final String code;
  final String name;
  final int amount;
  final String type;

  static UserRewardsRate fromJson(Map<String, dynamic> json) {
    final code = json['code'] as String;
    final name = json['name'] as String;
    final amount = json['amount'] as int;
    final type = json['type'] as String;
    return UserRewardsRate(code: code, name: name, amount: amount, type: type);
  }

  UserRewardsRate(
      {required this.code,
      required this.name,
      required this.amount,
      required this.type});
}
