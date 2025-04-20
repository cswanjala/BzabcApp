import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/myprofile/school_settings_response.dart';
import 'package:bzabcflutter/app/data/model/reports/delete_parent_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/remote/my_profile_remote_data_source/my_profile_remote_data_source.dart';

import 'package:bzabcflutter/app/data/repository/myprofile_repository/myprofile_repository.dart';

import 'package:get/get.dart';

class MyProfileRepositoryImpl implements MyProfileRepository {
  final MyProfileRemoteDataSource _myProfileRemoteSource =
      Get.find(tag: (MyProfileRemoteDataSource).toString());

  @override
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
      String zip) {
    return _myProfileRemoteSource.addOrUpdateAddress(
        addressLine1,
        addressLine2,
        city,
        country,
        email,
        firstName,
        lastName,
        region,
        telephone,
        type,
        zip);
  }

  @override
  Future<BaseResponse<UserResponse>> addOrUpdateAvatar(String avatarCropped) {
    return _myProfileRemoteSource.addOrUpdateAvatar(avatarCropped);
  }

  @override
  Future<BaseResponse<SuccessResponse>> changePasswordOfTheCurrentUser(
      String newPassword, String wPasswordConfirmation, String oldPassword) {
    return _myProfileRemoteSource.changePasswordOfTheCurrentUser(
        newPassword, wPasswordConfirmation, oldPassword);
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> deleteAddressByID(int id) {
    return _myProfileRemoteSource.deleteAddressByID(id);
  }

  @override
  Future<BaseResponse<SchoolSettingResponse>> getCurrentSchoolSettings(
      String dateFrom, String period, int offSet) {
    return _myProfileRemoteSource.getCurrentSchoolSettings(
        dateFrom, period, offSet);
  }

  @override
  Future<BaseResponse<UserAddressResponse>> getCurrentUserAddress(
      String dateFrom, String period, int offSet) {
    return _myProfileRemoteSource.getCurrentUserAddress(
        dateFrom, period, offSet);
  }

  @override
  Future<BaseResponse<UserResponse>> getCurrentUserSettings(
      String dateFrom, String period, int offSet) {
    return _myProfileRemoteSource.getCurrentUserSettings(
        dateFrom, period, offSet);
  }

  @override
  Future<BaseResponse<UserResponse>> updateCurrentUserSettings(
      int userId, String firstName, String lastName, String email, String phone,
      {String? password, String? imageData}) {
    return _myProfileRemoteSource.updateCurrentUserSettings(
        userId, firstName, lastName, email, phone,
        password: password, imageData: imageData);
  }

  @override
  Future<BaseResponse<DeleteParentResponse>> deleteAccount(
      {required String password}) {
    return _myProfileRemoteSource.deleteAccount(password: password);
  }
}
