import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/history_remote_data_source/history_remote_data_source.dart';


import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class HistoryRemoteDataSourceImpl extends BaseRemoteSource
    implements HistoryRemoteDataSource {
  Future<BaseResponse<UserResponse>> getUserData() async {
    var endpoint = "${DioProvider.baseUrl}/user";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<UserAddressResponse>> getUserAddress() {
    var endpoint = "${DioProvider.baseUrl}/user/addresses";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserAddressResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<CurrentSchoolResponse>> getCurrentSchool() {
    var endpoint = "${DioProvider.baseUrl}/school";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<TokenResponse>> changePassword(
      String newPassword, String wPasswordConfirmation, String oldPassword) {
    var endpoint = "${DioProvider.baseUrl}/user/password";
    var dioCall = dioClient.post(endpoint, data: {
      "newPassword": newPassword,
      "wPassword_confirmation": wPasswordConfirmation,
      "oldPassword": oldPassword
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> signupParentValidate(String email, String password) {
    var endpoint = "${DioProvider.baseUrl}/signUp/parent/validate/1";
    var dioCall = dioClient.post(endpoint, data: {
      "email": email,
      "password": password,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>>
      getStudentLoginHistoryInClassroom(
          String dateFrom, String period, int offSet) {
<<<<<<< HEAD
    // 
=======
    // : implement getStudentLoginHistoryInClassroom
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> getStudentLoginHistoryInSchool(
      String dateFrom, String period, int offSet) {
<<<<<<< HEAD
    // 
=======
    // : implement getStudentLoginHistoryInSchool
>>>>>>> review
    throw UnimplementedError();
  }
}
