import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_rates_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_transaction_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

abstract class UserRepository {
  // Get current user settings
  Future<BaseResponse<UserResponse>> getUserData();

  // Get get parent data by sdudent
  Future<bool> getStudentHasParent();

  // Get current user settings (Not working - Teacher,)
  Future<BaseResponse<UserAddressResponse>> getUserAddress();

  // Get current school settings (working - Teacher,)
  Future<BaseResponse<CurrentSchoolResponse>> getCurrentSchool();

  // Change password of the current user (Not working - Teacher,)
  Future<BaseResponse<TokenResponse>> changePassword(
      String newPassword, String wPasswordConfirmation, String oldPassword);

  // Change password of the current user (Not working - Teacher,)
  Future<bool> signupParentValidate(String email, String password);

  // Add Parent by student
  Future<dynamic> addParentByStudent(String email, String? password);

  Future<dynamic> linkToParentByStudent(
      String parentUsername, String returnUrl);

  Future<BaseResponse<UserRewardsResponse>> getUserRewards();
  Future<BaseResponse<UserRewardsHistoryResponse>> getUserRewardsHistory(
      int id);
  Future<BaseResponse<UserRewardsTransactionResponse>>
      addUserRewardsTransaction(
          int learnerId, String action, int amount, String description);
  Future<BaseResponse<UserRewardsRatesResponse>> getUserRewardsRates();
}
