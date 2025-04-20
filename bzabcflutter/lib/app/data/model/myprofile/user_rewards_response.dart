import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:hive/hive.dart';

part 'user_rewards_response.g.dart';

class UserRewardsResponse extends Data {
  UserRewardsResponse({
    required this.items,
  });

  final List<UserReward> items;
  int get lifetimePoints {
    return 0;
  }

  factory UserRewardsResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as List<dynamic>;
    final items = data.map((e) => UserReward.fromJson(e)).toList();
    return UserRewardsResponse(items: items);
  }

  @override
  fromJson(Map<String, dynamic> json) => UserRewardsResponse.fromJson(json);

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

@HiveType(typeId: 3)
class UserReward {
  @HiveField(0)
  final int studentId;
  @HiveField(1)
  final int bzPoints;
  @HiveField(2)
  final int walletPoints;
  @HiveField(3)
  final int lifetimePoints;

  static UserReward fromJson(Map<String, dynamic> json) {
    final bzPoints = json['bzPoints'] as int;
    final walletPoints = json['walletPoints'] as int;
    final lifetimePoints = json['lifetimePoints'] as int;
    final studentId = json['studentId'] as int;

    return UserReward(
        bzPoints: bzPoints,
        walletPoints: walletPoints,
        lifetimePoints: lifetimePoints,
        studentId: studentId);
  }

  UserReward({
    required this.bzPoints,
    required this.walletPoints,
    required this.lifetimePoints,
    required this.studentId,
  });
}

class UserRewardsData {
  final UserReward? userReward;

  UserRewardsData(this.userReward);
}
