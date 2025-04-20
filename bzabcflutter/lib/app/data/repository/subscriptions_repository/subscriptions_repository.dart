import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollment_autoguide_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_response.dart';

abstract class SubscriptionRepository {
  // Get subscriptions list (available for parents only)
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionsList();

  // Get user's subscriptions list (available for parents only)
  Future<BaseResponse<SubscriptionsResponse>> getUsersSubscriptionsList();

  // Get user's enrollments subscriptions list (available for parents only)
  Future<BaseResponse<SubscriptionEnrollmentsResponse>>
      getUsersEnrollmentsSubscriptionsList();

  // Get user's subscriptions list (available for parents only)
  // GET/subscriptions/enrollments/uid/usid
  Future<BaseResponse<SubscriptionsResponse>>
      getEnrollmentsSubscriptionsUidUsid(int studentId, int userSubscriptionId);

  //Get student subscriptions list
  Future<BaseResponse<SubscriptionsResponse>> getStudentSubscriptionsList(
      int studentId);

  // Get subscription Details
  Future<BaseResponse<SubscriptionsResponse>> getSubscriptionDetails(
      int subscriptionId);

  // Buy subscription
  Future<BaseResponse<SubscriptionsResponse>> buySubscription(
      int subscriptionId,
      int cardCvv,
      int cardExpMon,
      int cardExpYear,
      String cardHolder,
      String cardNumber,
      String cardType,
      String period);

  // Assign student to subscription course
  Future<String> subscriptionAssignStudent(
    int courseId,
    int subscriptionId,
    int studentId,
  );

  // Remove student from subscription course
  Future<bool> subscriptionUnassignStudent(
    int courseId,
    // int subscriptionId,
    // int studentId,
  );

  // Cancel subscription
  Future<BaseResponse<SubscriptionsResponse>> cancelSubscription(
    int courseId,
    int subscriptionId,
    int studentId,
  );

  // Buy subscription - Apple pay
  Future<bool> buySubscriptionApplePay(String productId, String receipt);

  // Buy subscription - Google pay
  Future<bool> buySubscriptionGooglePay(Map<String, dynamic> data);

  // Auto Guide Enrollment Subscription
  Future<BaseResponse<SubscriptionEnrollmentAutoguidResponse>>
      autoGuideEnrollmentUpdate(int studentId, bool autoGuide);
}
