import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/checkout_remote_data_source/checkout_remote_data_source.dart';

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class CheckoutRemoteDataSourceImpl extends BaseRemoteSource
    implements CheckoutRemoteDataSource {
  @override
  Future<BaseResponse<UserAddressResponse>> addUpdateCheckoutAddress() {
    var endpoint = "${DioProvider.baseUrl}/checkout/address";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserAddressResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserResponse>> getCheckoutAddress() {
    var endpoint = "${DioProvider.baseUrl}}/students";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> getLatestInvoiceInfo(String email, String password) {
    var endpoint = "${DioProvider.baseUrl}}/checkout/invoice";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TokenResponse>> makeCheckPayment(
      String billingAddressId, String shippingAddressId, String oldPassword) {
    var endpoint = "${DioProvider.baseUrl}}/checkout/check/create";
    var dioCall = dioClient.post(endpoint, data: {
      'billingAddressId': billingAddressId,
      'shippingAddressId': shippingAddressId
    });

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TokenResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> makeCreditCardPayment() {
    var endpoint = "${DioProvider.baseUrl}}/checkout/creditcard/create";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
