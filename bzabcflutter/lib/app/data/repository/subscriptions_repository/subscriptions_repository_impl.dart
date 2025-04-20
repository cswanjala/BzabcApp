import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollment_autoguide_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_response.dart';
import 'package:bzabcflutter/app/data/remote/subscriptions_remote_data_source/subscriptions_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';

import 'package:get/get.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource _dataRemoteSource =
      Get.find(tag: (SubscriptionRemoteDataSource).toString());

  @override
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionsList() {
    return _dataRemoteSource.getSubscriptionsList();
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> getUsersSubscriptionsList() {
    return _dataRemoteSource.getUsersSubscriptionsList();
  }

  @override
  Future<BaseResponse<SubscriptionEnrollmentsResponse>>
      getUsersEnrollmentsSubscriptionsList() {
    return _dataRemoteSource.getUsersEnrollmentsSubscriptionsList();
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>>
      getEnrollmentsSubscriptionsUidUsid(
          int studentId, int userSubscriptionId) {
    return _dataRemoteSource.getEnrollmentsSubscriptionsUidUsid(
        studentId, userSubscriptionId);
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> getStudentSubscriptionsList(
      int studentId) {
    return _dataRemoteSource.getStudentSubscriptionsList(studentId);
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionDetails(
      int subscriptionId) {
    return _dataRemoteSource.getSubscriptionDetails(subscriptionId);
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
    return _dataRemoteSource.buySubscription(subscriptionId, cardCvv,
        cardExpMon, cardExpYear, cardHolder, cardNumber, cardType, period);
  }

  @override
  Future<String> subscriptionAssignStudent(
      int courseId, int subscriptionId, int studentId) {
    return _dataRemoteSource.subscriptionAssignStudent(
        courseId, subscriptionId, studentId);
  }

  @override
  Future<bool> subscriptionUnassignStudent(int courseId) {
    //, int subscriptionId, int studentId
    return _dataRemoteSource
        .subscriptionUnassignStudent(courseId); //, subscriptionId, studentId
  }

  @override
  Future<BaseResponse<SubscriptionsResponse>> cancelSubscription(
      int courseId, int subscriptionId, int studentId) {
    return _dataRemoteSource.cancelSubscription(
        courseId, subscriptionId, studentId);
  }

  @override
  Future<bool> buySubscriptionApplePay(String productId, String receipt) {
    return _dataRemoteSource.buySubscriptionApplePay(productId, receipt);
  }

  @override
  Future<bool> buySubscriptionGooglePay(Map<String, dynamic> data) {
    return _dataRemoteSource.buySubscriptionGooglePay(data);
  }

  @override
  Future<BaseResponse<SubscriptionEnrollmentAutoguidResponse>>
      autoGuideEnrollmentUpdate(int studentId, bool autoGuide) {
    return _dataRemoteSource.autoGuideEnrollmentUpdate(studentId, autoGuide);
  }
}
