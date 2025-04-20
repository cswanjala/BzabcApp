import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'user_rewards_response.dart';

class UserRewardsTransactionResponse extends Data {
  UserRewardsTransactionResponse({
    required this.userReward,
  });

  final UserReward userReward;

  factory UserRewardsTransactionResponse.fromJson(Map<String, dynamic> json) {
    final reward = UserReward.fromJson(json);
    return UserRewardsTransactionResponse(userReward: reward);
  }

  @override
  fromJson(Map<String, dynamic> json) =>
      UserRewardsTransactionResponse.fromJson(json);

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
