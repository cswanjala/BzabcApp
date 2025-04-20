import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_rates_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_transaction_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

abstract class UserRemoteDataSource {
  Future<BaseResponse<UserResponse>> getUserData();

  Future<bool> getStudentHasParent();

  Future<BaseResponse<UserAddressResponse>> getUserAddress();

  Future<BaseResponse<CurrentSchoolResponse>> getCurrentSchool();

  Future<BaseResponse<TokenResponse>> changePassword(
      String newPassword, String wPasswordConfirmation, String oldPassword);

  Future<bool> signupParentValidate(String email, String password);

  Future addParentByStudent(String email, String? password);

  Future linkToParentByStudent(String parentUsername, String returnUrl);

  Future<BaseResponse<UserRewardsResponse>> getUserRewards();
  Future<BaseResponse<UserRewardsHistoryResponse>> getUserRewardsHistory(
      int id);

  Future<BaseResponse<UserRewardsTransactionResponse>>
      addUserRewardsTransaction(
          int learnerId, String action, int amount, String description);

  Future<BaseResponse<UserRewardsRatesResponse>> getUserRewardsRates();
}
