import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

const String userResponseBoxConst = 'UserResponseBox';

class LocalDataSourceImpl implements LocalDataSource {
  final Box userResponseBox = Get.find<Box>(tag: userResponseBoxConst);

  LocalDataSourceImpl();

  static var authUserResponse = <UserResponse>[].obs;

  @override
  UserResponse? getAuthUserResponse() {
    if (authUserResponse.isEmpty) return null;

    return authUserResponse[0];
  }

  @override
  void setAuthUserResponse(UserResponse response) {
    authUserResponse.value = [response];
  }

  @override
  Future<void> cacheUserDataResponse(UserResponse result) async {
    await userResponseBox.put('${result.id}', result);

    setAuthUserResponse(result);
  }

  @override
  UserResponse getUserResponse(int id) {
    return userResponseBox.get('$id');
  }

  @override
  bool containsUserResponse(int id) {
    return userResponseBox.containsKey('$id');
  }

  @override
  deleteUserResponses() async {
    authUserResponse.value = [];
    userResponseBox.clear();
    // await userResponseBox.deleteAll();
    // userResponseBox.toMap().forEach((key, value) {
    //   userResponseBox.delete(key);
    // });

    return;
  }

  String userRewardKey(int userId) {
    return 'user_reward_$userId';
  }

  @override
  Future<void> addUserReward(UserReward reward) async {
    await userResponseBox.put(userRewardKey(reward.studentId), reward);
  }

  @override
  UserReward? getUserReward(int userId) {
    if (userResponseBox.containsKey(userRewardKey(userId))) {
      return userResponseBox.get(userRewardKey(userId));
    }

    return null;
  }
}
