import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/qrcode_result_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

abstract class AuthRemoteDataSource {
  // authenticate user and get auth token
  Future<BaseResponse<TokenResponse>> authenticate(
      String username, String password);

  // generate auth token through refresh token
  Future<BaseResponse<TokenResponse>> refreshAuth(String refreshToken);

  // student login
  Future<BaseResponse<TokenResponse>> studentLogin(String username);

  // logout the user
  Future<BaseResponse<void>> logout();

  Future<BaseResponse<void>> resetPassword(
      String username, String prefferedLanguage);

  Future<BaseResponse<void>> signupConfirmation(
      String username, String password);

  Future<BaseResponse<void>> updatePassword(
      String id, String hash, String newPassword);

  Future<BaseResponse<QrCodeResultResponse>> generateQrcode();

  Future<dynamic> checkQrCode(String token);

  Future<dynamic> confirmQrcode(String token);

  Future<BaseResponse<TokenResponse>> getParentToken(
      {required String returnToken});
}
