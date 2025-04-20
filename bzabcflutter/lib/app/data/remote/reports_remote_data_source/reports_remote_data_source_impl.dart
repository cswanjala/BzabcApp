import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/latest_invoice_info_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/checkout_billing_address_response.dart';
import 'package:bzabcflutter/app/data/model/reports/all_student_attempts_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

import 'package:bzabcflutter/app/data/remote/reports_remote_data_source/reports_remote_data_source.dart';

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class ReportsRemoteDataSourceImpl extends BaseRemoteSource
    implements ReportsRemoteDataSource {
  Future<BaseResponse<UserResponse>> getid({required int id}) {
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

  Future<BaseResponse<CurrentSchoolResponse>> addStoreItemtoShoppingCard(
      {required int itemId}) {
    var endpoint = "${DioProvider.baseUrl}/store/add-to-card/$itemId";
    var dioCall = dioClient.post(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<UserResponse>> getShoppingCardInfo(
      {required String period, required String dateFrom, required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/shopping-card";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<CurrentSchoolResponse>> getStoreDownloads() {
    var endpoint = "${DioProvider.baseUrl}/store/downloads";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<CurrentSchoolResponse>> getUnassignedCourseCredits(
      {required String period, required String dateFrom, required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/unassigned-items";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<CurrentSchoolResponse>> removeItemFromShoppingCard(
      {required int id}) {
    var endpoint = "${DioProvider.baseUrl}/store/remove-from-card/$id";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<CurrentSchoolResponse>> searchStoreItemDetails(
      {required int id,
      required String period,
      required String dateFrom,
      required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/items$id";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<UserAddressResponse>> searchStoreItems(
      {required String period, required String dateFrom, required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/items";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserAddressResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  Future<BaseResponse<CurrentSchoolResponse>> updateShoppingCardItemQuantity(
      {required int shoppingCardItemId}) {
    var endpoint = "${DioProvider.baseUrl}/store/items/$shoppingCardItemId";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<AllStudentAttempts>> getAllAttemptsByStudentsId(
      {required int id, int page = 1}) {
    var endpoint =
        "${DioProvider.baseUrl}/reports/attempts-all/$id?page=$page&perPage=1000";
    var dioCall = dioClient.get(endpoint);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<AllStudentAttempts>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getAllStudentsAttempts() {
<<<<<<< HEAD
    // 
=======
    // : implement getAllStudentsAttempts
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolCharts() {
<<<<<<< HEAD
    // 
=======
    // : implement getBaseSchoolCharts
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolLessons(
      {required String period, required String dateFrom, required int offset}) {
<<<<<<< HEAD
    // 
=======
    // : implement getBaseSchoolLessons
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<CheckoutBillingAddressResponse>> getBaseSchoolStatistics(
      {required String period, required String dateFrom, required int offset}) {
<<<<<<< HEAD
    // 
=======
    // : implement getBaseSchoolStatistics
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolUnits(
      {required String period, required String dateFrom, required int offset}) {
<<<<<<< HEAD
    // 
=======
    // : implement getBaseSchoolUnits
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getClassroomsStatics() {
<<<<<<< HEAD
    //
=======
    // : implement getClassroomsStatics
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getHomeroomsStatics() {
<<<<<<< HEAD
    //
=======
    // : implement getHomeroomsStatics
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getSchoolStatistics() {
<<<<<<< HEAD
    //
=======
    // : implement getSchoolStatistics
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getStudentsStatics() {
<<<<<<< HEAD
    // 
=======
    // : implement getStudentsStatics
>>>>>>> review
    throw UnimplementedError();
  }
}
