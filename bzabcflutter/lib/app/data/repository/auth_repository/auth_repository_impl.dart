import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/qrcode_result_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source.dart';

import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:get/get.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _userRemoteSource =
      Get.find(tag: (AuthRemoteDataSource).toString());

  @override
  Future<BaseResponse<TokenResponse>> authenticate(
      String username, String password) {
    return _userRemoteSource.authenticate(username, password);
  }

  @override
  Future<BaseResponse<void>> logout() {
    return _userRemoteSource.logout();
  }

  @override
  Future<BaseResponse<TokenResponse>> refreshAuth(String refreshToken) {
    return _userRemoteSource.refreshAuth(refreshToken);
  }

  @override
  Future<BaseResponse<void>> resetPassword(
      String username, String prefferedLanguage) {
    return _userRemoteSource.resetPassword(username, prefferedLanguage);
  }

  @override
  Future<BaseResponse<void>> signupConfirmation(
      String username, String password) {
    return _userRemoteSource.signupConfirmation(username, password);
  }

  @override
  Future<BaseResponse<TokenResponse>> studentLogin(String username) {
    return _userRemoteSource.studentLogin(username);
  }

  @override
  Future<BaseResponse<void>> updatePassword(
      String id, String hash, String newPassword) {
    return _userRemoteSource.updatePassword(id, hash, newPassword);
  }

  @override
  Future<dynamic> checkQrCode(String token) {
    return _userRemoteSource.checkQrCode(token);
  }

  @override
  Future confirmQrcode(String token) {
    return _userRemoteSource.confirmQrcode(token);
  }

  @override
  Future<BaseResponse<QrCodeResultResponse>> generateQrcode() {
    return _userRemoteSource.generateQrcode();
  }

  @override
  Future<BaseResponse<TokenResponse>> getParentToken(String returnToken) {
    return _userRemoteSource.getParentToken(returnToken: returnToken);
  }
}
