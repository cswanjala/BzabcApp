import 'package:bzabcflutter/app/core/base/base_remote_source.dart';

import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollment_autoguide_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_response.dart';
import 'package:bzabcflutter/app/data/remote/subscriptions_remote_data_source/subscriptions_remote_data_source.dart';

import 'package:bzabcflutter/app/network/dio_provider.dart';
import 'package:flutter/foundation.dart';

class SubscriptionRemoteDataSourceImpl extends BaseRemoteSource
    implements SubscriptionRemoteDataSource {
  @override
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionsList() {
    var endpoint = "${DioProvider.baseUrl}/subscriptions";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> getUsersSubscriptionsList() {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/user";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionEnrollmentsResponse>>
      getUsersEnrollmentsSubscriptionsList() {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/enrollments";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionEnrollmentsResponse>.fromJson(
              response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>>
      getEnrollmentsSubscriptionsUidUsid(
          int studentId, int userSubscriptionId) {
    var endpoint =
        "${DioProvider.baseUrl}/subscriptions/enrollments/$studentId/$userSubscriptionId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> getStudentSubscriptionsList(
      int studentId) {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/students/$studentId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionDetails(
      int subscriptionId) {
    var endpoint =
        "${DioProvider.baseUrl}/subscriptions/detail/$subscriptionId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> buySubscription(
      int subscriptionId,
      int cardCvv,
      int cardExpMon,
      int cardExpYear,
      String cardHolder,
      String cardNumber,
      String cardType,
      String period) {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/subscribe";
    var dioCall = dioClient.post(endpoint, data: {
      "cardCvv2": cardCvv,
      "cardExpMonth": cardExpMon,
      "cardExpYear": cardExpYear,
      "cardHolder": cardHolder,
      "cardNumber": cardNumber,
      "cardType": cardType,
      "period": period,
      "subscriptionId": subscriptionId,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String> subscriptionAssignStudent(
      int courseId, int subscriptionId, int studentId) {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/assign-student";
    var dioCall = dioClient.post(endpoint, data: {
      "courseId": courseId,
      "subscriptionId": subscriptionId,
      "studentId": studentId,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) => response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> subscriptionUnassignStudent(int courseId) {
    //, int subscriptionId, int studentId
    var endpoint =
        "${DioProvider.baseUrl}/subscriptions/unassign-student/$courseId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) => true);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> cancelSubscription(
      int courseId, int subscriptionId, int studentId) {
    var endpoint =
        "${DioProvider.baseUrl}/subscriptions/cancel-subscribtion/$courseId/$subscriptionId/$studentId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> buySubscriptionApplePay(String productId, String receipt) {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/apple-pay";
    var dioCall = dioClient.post(endpoint, data: {
      "productId": productId,
      "receipt": receipt,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        // ignore: unused_local_variable
        Map<String, dynamic> json = response.data; //todo: //check data
        if (kDebugMode) {
          print(json);
        }
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> buySubscriptionGooglePay(Map<String, dynamic> data) {
    var endpoint = "${DioProvider.baseUrl}/subscriptions/google-pay";
    var dioCall = dioClient.post(endpoint, data: {"receipt": data});

    try {
      return callApiWithErrorParser(dioCall).then((response) => true); //todo:
      // return callApiWithErrorParser(dioCall).then((response) =>
      //     BaseResponse<SubscriptionsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SubscriptionEnrollmentAutoguidResponse>>
      autoGuideEnrollmentUpdate(int studentId, bool autoGuide) {
    var endpoint =
        "${DioProvider.baseUrl}/student-parents/auto-guide/$studentId";
    var dioCall = dioClient.put(endpoint, data: {
      "id": studentId,
      "autoguide": autoGuide,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SubscriptionEnrollmentAutoguidResponse>.fromJson(
              response.data));
    } catch (e) {
      rethrow;
    }
  }
}
