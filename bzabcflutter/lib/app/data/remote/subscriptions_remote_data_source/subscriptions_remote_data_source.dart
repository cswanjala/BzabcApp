import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollment_autoguide_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_response.dart';

abstract class SubscriptionRemoteDataSource {
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionsList();

  Future<BaseResponse<SubscriptionsResponse>> getUsersSubscriptionsList();

  Future<BaseResponse<SubscriptionEnrollmentsResponse>>
      getUsersEnrollmentsSubscriptionsList();

  Future<BaseResponse<SubscriptionsResponse>>
      getEnrollmentsSubscriptionsUidUsid(int studentId, int userSubscriptionId);

  Future<BaseResponse<SubscriptionsResponse>> getStudentSubscriptionsList(
      int studentId);

  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionDetails(
      int subscriptionId);

  Future<BaseResponse<SubscriptionsResponse>> buySubscription(
      int subscriptionId,
      int cardCvv,
      int cardExpMon,
      int cardExpYear,
      String cardHolder,
      String cardNumber,
      String cardType,
      String period);

  Future<String> subscriptionAssignStudent(
    int courseId,
    int subscriptionId,
    int studentId,
  );

  Future<bool> subscriptionUnassignStudent(
    int courseId,
    // int subscriptionId,
    // int studentId,
  );

  Future<BaseResponse<SubscriptionsResponse>> cancelSubscription(
    int courseId,
    int subscriptionId,
    int studentId,
  );

  Future<bool> buySubscriptionApplePay(String productId, String receipt);

  Future<bool> buySubscriptionGooglePay(Map<String, dynamic> data);

  // Auto Guide Enrollment Subscription
  Future<BaseResponse<SubscriptionEnrollmentAutoguidResponse>>
      autoGuideEnrollmentUpdate(int studentId, bool autoGuide);
}
