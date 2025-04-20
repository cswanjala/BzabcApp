import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';

abstract class LocalDataSource {
  UserResponse getUserResponse(int id);
  void setAuthUserResponse(UserResponse response);
  UserResponse? getAuthUserResponse();
  Future<void> deleteUserResponses();
  bool containsUserResponse(int id);
  Future<void> cacheUserDataResponse(UserResponse result);
  Future<void> addUserReward(UserReward reward);
  UserReward? getUserReward(int userId);
}
