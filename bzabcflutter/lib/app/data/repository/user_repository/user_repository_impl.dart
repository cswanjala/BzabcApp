import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_rates_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_transaction_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';

import 'package:get/get.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _userRemoteSource =
      Get.find(tag: (UserRemoteDataSource).toString());

  @override
  Future<BaseResponse<UserResponse>> getUserData() {
    return _userRemoteSource.getUserData();
  }

  @override
  Future<bool> getStudentHasParent() {
    return _userRemoteSource.getStudentHasParent();
  }

  @override
  Future<BaseResponse<UserAddressResponse>> getUserAddress() {
    return _userRemoteSource.getUserAddress();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getCurrentSchool() {
    return _userRemoteSource.getCurrentSchool();
  }

  @override
  Future<BaseResponse<TokenResponse>> changePassword(
      String newPassword, String wPasswordConfirmation, String oldPassword) {
    return _userRemoteSource.changePassword(
        newPassword, wPasswordConfirmation, oldPassword);
  }

  @override
  Future<bool> signupParentValidate(String email, String password) {
    return _userRemoteSource.signupParentValidate(email, password);
  }

  @override
  Future addParentByStudent(String email, String? password) {
    return _userRemoteSource.addParentByStudent(email, password);
  }

  @override
  Future linkToParentByStudent(String parentUsername, String returnUrl) {
    return linkToParentByStudent(parentUsername, returnUrl);
  }

  @override
  Future<BaseResponse<UserRewardsResponse>> getUserRewards() {
    return _userRemoteSource.getUserRewards();
  }

  @override
  Future<BaseResponse<UserRewardsHistoryResponse>> getUserRewardsHistory(
      int id) {
    return _userRemoteSource.getUserRewardsHistory(id);
  }

  @override
  Future<BaseResponse<UserRewardsTransactionResponse>>
      addUserRewardsTransaction(
          int learnerId, String action, int amount, String description) {
    return _userRemoteSource.addUserRewardsTransaction(
        learnerId, action, amount, description);
  }

  @override
  Future<BaseResponse<UserRewardsRatesResponse>> getUserRewardsRates() {
    return _userRemoteSource.getUserRewardsRates();
  }
}
