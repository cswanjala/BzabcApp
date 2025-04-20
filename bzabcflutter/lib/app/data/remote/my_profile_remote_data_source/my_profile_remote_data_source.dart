import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/school_settings_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/reports/delete_parent_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';

abstract class MyProfileRemoteDataSource {
  Future<BaseResponse<UserResponse>> getCurrentUserSettings(
      String dateFrom, String period, int offSet);
  Future<BaseResponse<UserAddressResponse>> getCurrentUserAddress(
      String dateFrom, String period, int offSet);
  Future<BaseResponse<SchoolSettingResponse>> getCurrentSchoolSettings(
      String dateFrom, String period, int offSet);
  Future<BaseResponse<SuccessResponse>> changePasswordOfTheCurrentUser(
      String newPassword, String wPasswordConfirmation, String oldPassword);
  Future<BaseResponse<SuccessResponse>> addOrUpdateAddress(
      String addressLine1,
      String addressLine2,
      String city,
      String country,
      String email,
      String firstName,
      String lastName,
      String region,
      String telephone,
      String type,
      String zip);
  Future<BaseResponse<UserResponse>> addOrUpdateAvatar(String avatarCropped);
  Future<BaseResponse<UserResponse>> updateCurrentUserSettings(
      int userId, String firstName, String lastName, String email, String phone,
      {String? password, String? imageData});
  Future<BaseResponse<DeleteParentResponse>> deleteAccount(
      {required String password});
  Future<BaseResponse<StudentHistoryResponse>> deleteAddressByID(int id);
}
