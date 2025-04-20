import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:get/get.dart';
import 'dart:io';

import '../../../data/model/subscription/subscriptions_response.dart';
import '../../../routes/app_pages.dart';

class SubscriptionHelper {
  final SubscriptionRepository _subscriptionRepository =
      Get.find(tag: (SubscriptionRepository).toString());
  List<SubscriptionEnrollmentResponse>? purchasedSubscriptions;
  List<SubscriptionResponse>? allSubscription;

  Future<void> initialize() async {
    await _getEnrollments();
    await getSubscription();
  }

  Future<void> getSubscription() async {
    var _subscriptionService = _subscriptionRepository.getSubscriptionsList();
    final response = await _subscriptionService;
    allSubscription = response.data.data;
    }

  Future<void> _getEnrollments() async {
    var enrollmentsService =
        _subscriptionRepository.getUsersEnrollmentsSubscriptionsList();

    final response = await enrollmentsService;
    final paymentType = Platform.isAndroid ? 'android' : 'applepay';
    List<SubscriptionEnrollmentResponse> resultList = [];

    for (final item in response.data.data) {
      if (item.paymentType == paymentType &&
          item.isActive == true &&
          item.id != null) {
        resultList.add(item);
      }
    }

    purchasedSubscriptions = resultList;
  }

  void sendToSub() {
    if (purchasedSubscriptions != null && purchasedSubscriptions!.isNotEmpty) {
<<<<<<< HEAD
      Get.toNamed(Routes.subscriptionsHasSubNav);
=======
      Get.toNamed(Routes.SubscriptionsHasSubNav);
>>>>>>> review
    } else {
      Get.toNamed(Routes.subscriptionsNav);
    }
  }
}
