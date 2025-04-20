import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/myprofile/school_settings_response.dart';
import 'package:bzabcflutter/app/data/model/reports/delete_parent_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/remote/my_profile_remote_data_source/my_profile_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import 'package:dio/dio.dart';

import '/app/core/base/base_remote_source.dart';

class MyProfileRemoteDataSourceImpl extends BaseRemoteSource
    implements MyProfileRemoteDataSource {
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
    var endpoint = "${DioProvider.baseUrl}/user/address";
    var dioCall = dioClient.post(endpoint, data: {
      "addressLine1": addressLine1,
      "addressLine2": addressLine2,
      "city": city,
      "country": country,
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "region": region,
      "telephone": telephone,
      "type": type,
      "zip": zip
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<SuccessResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserResponse>> addOrUpdateAvatar(String avatarCropped) {
    var endpoint = "${DioProvider.baseUrl}/user/image";
    var dioCall = dioClient.post(endpoint, data: {
      "avatarCropped": avatarCropped

      /// it must be comming in the Form of the File Path
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SuccessResponse>> changePasswordOfTheCurrentUser(
      String newPassword, String wPasswordConfirmation, String oldPassword) {
    var endpoint = "${DioProvider.baseUrl}/user/password";
    var dioCall = dioClient.post(endpoint, data: {
      "newPassword": newPassword,
      "wPassword_confirmation": wPasswordConfirmation,
      "oldPassword": oldPassword
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<SuccessResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> deleteAddressByID(int id) {
    var endpoint = "${DioProvider.baseUrl}/user/address/$id";
    var dioCall = dioClient.delete(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SchoolSettingResponse>> getCurrentSchoolSettings(
      String dateFrom, String period, int offSet) {
    var endpoint = "${DioProvider.baseUrl}/school";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SchoolSettingResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserAddressResponse>> getCurrentUserAddress(
      String dateFrom, String period, int offSet) {
    var endpoint = "${DioProvider.baseUrl}/user/addresses";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserAddressResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserResponse>> getCurrentUserSettings(
      String dateFrom, String period, int offSet) {
    var endpoint = "${DioProvider.baseUrl}/user";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserResponse>> updateCurrentUserSettings(
      int userId, String firstName, String lastName, String email, String phone,
      {String? password, String? imageData}) {
    var endpoint = "${DioProvider.baseUrl}/user";
    Map<String, String> data = {
      'id': userId.toString(),
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phone,
    };
    if (imageData != null) {
      data['avatarCropped'] = imageData;
    }
    if (password != null) {
      data['password'] = password;
    }

    var dioCall = dioClient.put(endpoint, data: data);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<DeleteParentResponse>> deleteAccount(
      {required String password}) async {
    final endpoint = "${DioProvider.baseUrl}/parents";
    final data = {'password': password};
    var dioCall = dioClient.delete(endpoint,
        data: data,
        options: Options(contentType: Headers.formUrlEncodedContentType));

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<DeleteParentResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
