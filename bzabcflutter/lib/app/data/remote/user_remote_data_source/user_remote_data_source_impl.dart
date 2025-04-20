import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_rates_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_transaction_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:flutter/foundation.dart';

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class UserRemoteDataSourceImpl extends BaseRemoteSource
    implements UserRemoteDataSource {
  @override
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

  @override
  Future<bool> getStudentHasParent() async {
    var endpoint = "${DioProvider.baseUrl}/student-parents";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        final data = response.data['data'] as List?;
        return (data != null && data.isNotEmpty);
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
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

  @override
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

  @override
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

  @override
  Future<bool> signupParentValidate(String email, String password) {
    var endpoint = "${DioProvider.baseUrl}/signUp/parent/validate/1";
    var dioCall = dioClient.post(endpoint, data: {
      "email": email,
      "password": password,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) {
<<<<<<< HEAD
        if (kDebugMode) {
          print(response.data);
        }
=======
>>>>>>> review
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future addParentByStudent(String email, String? password) {
    var endpoint = "${DioProvider.baseUrl}/student-parents/request";
    var data = {"email": email};
    if (password != null) {
      data["password"] = password;
    }
    var dioCall = dioClient.post(endpoint, data: data);

    try {
      return callApiWithErrorParser(dioCall).then((response) => response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future linkToParentByStudent(String parentUsername, String returnUrl) {
    var endpoint = "${DioProvider.baseUrl}/student-parents";
    var dioCall = dioClient.post(endpoint, data: {
      "parentUsername": parentUsername,
      "returnUrl": 'https://bzabc.tv/students/accept'
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) => response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserRewardsResponse>> getUserRewards() {
    var endpoint = "${DioProvider.baseUrl}/user-rewards";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserRewardsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserRewardsHistoryResponse>> getUserRewardsHistory(
      int id) {
    var endpoint = "${DioProvider.baseUrl}/user-rewards/history/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserRewardsHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserRewardsTransactionResponse>>
      addUserRewardsTransaction(
          int learnerId, String action, int amount, String description) {
    var endpoint = "${DioProvider.baseUrl}/user-rewards/transaction/$learnerId";
    var data = {"action": action, "amount": amount, "description": description};
    var dioCall = dioClient.post(endpoint, data: data);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserRewardsTransactionResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserRewardsRatesResponse>> getUserRewardsRates() {
    var endpoint = "${DioProvider.baseUrl}/user-rewards-rates";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserRewardsRatesResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
