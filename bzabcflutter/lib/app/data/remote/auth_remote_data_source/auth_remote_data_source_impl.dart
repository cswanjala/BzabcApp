import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/qrcode_result_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source.dart';

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class AuthRemoteDataSourceImpl extends BaseRemoteSource
    implements AuthRemoteDataSource {
  @override
  Future<BaseResponse<TokenResponse>> authenticate(
      String username, String password) {
    var endpoint = "${DioProvider.baseUrl}/session";
    var dioCall = dioClient.post(endpoint, data: {
      "username": username,
      "password": password,
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<void>> logout() {
    var endpoint = "${DioProvider.baseUrl}/session/destroy";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TokenResponse>> refreshAuth(String refreshToken) {
    var endpoint = "${DioProvider.baseUrl}/session/refresh";
    var dioCall =
        dioClient.post(endpoint, data: {"refreshToken": refreshToken});

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<void>> resetPassword(
      String username, String prefferedLanguage) {
    var data = {"username": username};
    if (prefferedLanguage.isNotEmpty) {
      data['lang'] = prefferedLanguage;
    }
    var endpoint = "${DioProvider.baseUrl}/auth/reset-password";
    var dioCall = dioClient.post(endpoint, data: data);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<SuccessResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<void>> signupConfirmation(
      String username, String password) {
    var data = {"username": username, "password": password};

    var endpoint = "${DioProvider.baseUrl}/signUp/confirmation/resend";
    var dioCall = dioClient.post(endpoint, data: data);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SuccessResponse>(
              data: SuccessResponse(success: true), meta: []));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TokenResponse>> studentLogin(String username) {
    var endpoint = "${DioProvider.baseUrl}/auth/student-login";

    var dioCall = dioClient.post(endpoint, data: {"username": username});

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<void>> updatePassword(
      String id, String hash, String newPassword) {
    var endpoint = "${DioProvider.baseUrl}/auth/update-password";
    var dioCall = dioClient.post(endpoint, data: {
      "user_id": id,
      "security_hash": hash,
      "new_password": newPassword
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<dynamic> checkQrCode(String token) {
    var endpoint = "${DioProvider.baseUrl}/auth/check-qr";
    var dioCall = dioClient.post(endpoint, queryParameters: {"token": token});

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        if (response.data == "") {
          return false;
        } else {
          return BaseResponse<TokenResponse>.fromJson(response.data);
        }
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future confirmQrcode(String token) {
    var endpoint = "${DioProvider.baseUrl}/auth/confirm-qr";
    var dioCall = dioClient.post(endpoint, data: {"token": token});

    try {
      return callApiWithErrorParser(dioCall).then((response) => response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<QrCodeResultResponse>> generateQrcode() {
    var endpoint = "${DioProvider.baseUrl}/auth/generate-qr";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<QrCodeResultResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TokenResponse>> getParentToken(
      {required String returnToken}) {
    var endpoint = "${DioProvider.baseUrl}/auth/return-back";
    var dioCall = dioClient.post(endpoint, data: {"token": returnToken});

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}


// GET /auth/generate-qr - server should return QR code in base64 with encripted token
// POST /auth/confirm-qr  - call this API from logged in device and pass token from step 1
// POST /auth/check-qr - call this API from non logged in device and pass token, system should return auth token when QR is confirmed
