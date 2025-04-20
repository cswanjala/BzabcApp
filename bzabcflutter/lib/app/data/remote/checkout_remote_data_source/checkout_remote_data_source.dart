import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

abstract class CheckoutRemoteDataSource {
  Future<BaseResponse<UserResponse>> getCheckoutAddress();

  Future<BaseResponse<UserAddressResponse>> addUpdateCheckoutAddress();

  Future<BaseResponse<CurrentSchoolResponse>> makeCreditCardPayment();

  Future<BaseResponse<TokenResponse>> makeCheckPayment(
      String newPassword, String wPasswordConfirmation, String oldPassword);

  Future<bool> getLatestInvoiceInfo(String email, String password);
}
