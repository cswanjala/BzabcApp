import 'dart:async';
import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_response.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

class SubscriptionsController extends BaseController {
  RxInt chooseNumberOfLearners = 4.obs;
  Rx<SubscriptionPeriod> selectedPeriod = SubscriptionPeriod.month.obs;

  var allSubscription = <SubscriptionResponse>[].obs;
  var products = <String, ProductDetails>{}.obs;
  final _isProductsLoaded = false.obs;
  var purchasedSubscriptions = <SubscriptionEnrollmentResponse>[].obs;
  var _purchasedSubscriptionsLoaded = false;
  String? _purchaseInProcessId;

  final SubscriptionRepository _subscriptionRepository =
      Get.find(tag: (SubscriptionRepository).toString());

  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  @override
  void onInit() {
    final Stream<List<PurchaseDetails>> purchaseUpdated =
        _inAppPurchase.purchaseStream;
    _subscription =
        purchaseUpdated.listen((List<PurchaseDetails> purchaseDetailsList) {
      _listenToPurchaseUpdated(purchaseDetailsList);
    }, onDone: () {
      _subscription.cancel();
    }, onError: (Object error) {
      // handle error here.
    });

    showBaseWidgets.value = false;

    getSubscription();
    _getEnrollments();

    super.onInit();
  }

  @override
  void onClose() {
    chooseNumberOfLearners.close();
    selectedPeriod.close();
    allSubscription.close();
    super.onClose();
  }

  @override
  void onHidden() {}

  void setSelectedPeriod(SubscriptionPeriod period) {
    selectedPeriod.value = period;
  }

  void toChangeNumberOfLearners(newval) {
    chooseNumberOfLearners.value = newval;
  }

  _hideLoadingIndicatorIfNeeded() {
    if (!_isDataLoading()) {
      hideLoading();
    }
  }

  bool _isDataLoading() {
    return !_isProductsLoaded.value && !_purchasedSubscriptionsLoaded;
  }

  bool isCurrentSubscriptionPurchased() {
    final subscriptionId = _currentSubscriptionId();
    if (subscriptionId != null) {
      return isSubscriptionPurchased(subscriptionId);
    }

    return false;
  }

  bool isSubscriptionPurchased(String id) {
    SubscriptionResponse? subscription;
    String? periodFilter;

    if (Platform.isAndroid) {
      subscription = allSubscription.firstWhereOrNull((element) =>
          element.googleIdMonthly == id || element.googleIdYearly == id);
      periodFilter = subscription?.googleIdMonthly == id ? 'month' : 'year';
    } else {
      subscription = allSubscription.firstWhereOrNull((element) =>
          element.appleIdMonthly == id || element.appleIdYearly == id);
      periodFilter = subscription?.appleIdMonthly == id ? 'month' : 'year';
    }

    if (subscription == null) {
      return false;
    }

    final purchasedItem = purchasedSubscriptions.firstWhereOrNull((element) {
      if (element.period == periodFilter &&
          element.allowedStudents == subscription!.allowedStudents) {
        return true;
      }
      return false;
    });

    return purchasedItem != null;
  }

  Future<void> getSubscription() async {
    showLoading();

    var _subscriptionService = _subscriptionRepository.getSubscriptionsList();

    await callDataService(
      _subscriptionService,
      onSuccess: _handleSubscriptionFetch,
      onError: (e) {
        _isProductsLoaded.value = true;
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    _hideLoadingIndicatorIfNeeded();
  }

  Future<void> _handleSubscriptionFetch(
      BaseResponse<SubscriptionsResponse> response) async {
    allSubscription.value = response.data.data;

    //print all subscriptions

    await _initStoreInfo();
    _isProductsLoaded.value = true;
  }

  Future<void> _initStoreInfo() async {
    final bool isAvailable = await _inAppPurchase.isAvailable();

    if (!isAvailable) {
      return;
    }

    // final _kIds = _platformProductIds();
    const Set<String> _kIds = <String>{
      'tv.bzabc.100kpoints',
      'tv.bzabc.annual_1_user',
      'tv.bzabc.1month_5_users',
      'tv.bzabc.annual_5_users'
    };

    // final ProductDetailsResponse response =
    //     await InAppPurchase.instance.queryProductDetails(_kIds);
    final ProductDetailsResponse response =
        await InAppPurchase.instance.queryProductDetails(_kIds);

<<<<<<< HEAD
    if (response.notFoundIDs.isNotEmpty) {
      if (kDebugMode) {
        print('#### not found product IDs = ${response.notFoundIDs}');
      }
    }
    if (kDebugMode) {
      print(
        "#### Valid Product IDs = ${response.productDetails.map((e) => e.id)}");
    }
=======
    if (response.notFoundIDs.isNotEmpty) {}
>>>>>>> review

    products.value = {for (var v in response.productDetails) v.id: v};
  }

  _getEnrollments() async {
    var enrollmentsService =
        _subscriptionRepository.getUsersEnrollmentsSubscriptionsList();

    await callDataService(
      enrollmentsService,
      onSuccess: _handleEnrollmentsFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    _purchasedSubscriptionsLoaded = true;
    _hideLoadingIndicatorIfNeeded();
  }

  void _handleEnrollmentsFetch(
      BaseResponse<SubscriptionEnrollmentsResponse> response) {
    final paymentType =
        Platform.isAndroid ? 'android' : 'applepay'; //todo: check android
    List<SubscriptionEnrollmentResponse> resultList = [];

    for (final item in response.data.data) {
      if (item.paymentType == paymentType &&
          item.isActive == true &&
          item.id != null) {
        resultList.add(item);
      }
    }

    purchasedSubscriptions.value = resultList;
  }

  String? _currentSubscriptionId({SubscriptionPeriod? period}) {
    //todo: check android)
    if (chooseNumberOfLearners.value >= allSubscription.length) {
      return null;
    }

    final subscription = allSubscription[chooseNumberOfLearners.value];
    String subscriptionId = '';
    if (period != null) {
      selectedPeriod.value = period;
    }
<<<<<<< HEAD
    // ignore: unrelated_type_equality_checks
    if (selectedPeriod == SubscriptionPeriod.month) {
=======
    if (selectedPeriod.value == SubscriptionPeriod.MONTH) {
>>>>>>> review
      subscriptionId = Platform.isAndroid
          ? subscription.googleIdMonthly
          : subscription.appleIdMonthly;
    } else {
      subscriptionId = Platform.isAndroid
          ? subscription.googleIdYearly
          : subscription.appleIdYearly;
    }
    return subscriptionId;
  }

  ProductDetails? _currentProductDetails({SubscriptionPeriod? period}) {
    final subscriptionId = _currentSubscriptionId(period: period);
    // final subscriptionId =  'tv.bzabc.100kpoints';
    if (subscriptionId == null) {
      return null;
    }
    return products[subscriptionId];
  }

  String currentProductInfo(SubscriptionPeriod? period) {
    if (allSubscription.isEmpty || !_isProductsLoaded.value) {
      return '';
    }

    String periodStr =
        selectedPeriod == SubscriptionPeriod.month ? 'Monthly' : 'Annually';
    if (period != null) {
      periodStr = period == SubscriptionPeriod.month ? 'Monthly' : 'Annually';
    }
    final productDetails = _currentProductDetails(period: period);
    if (productDetails != null) {
      return ' ${productDetails.price}  $periodStr';
    }

    final subscription = allSubscription[chooseNumberOfLearners.value];
    var resultText = '';
<<<<<<< HEAD
    if (selectedPeriod == SubscriptionPeriod.month) {
      resultText =
          '${subscription.priceMonthly} ${subscription.currency} / $periodStr';
=======
    if (selectedPeriod.value == SubscriptionPeriod.MONTH) {
      double priceMonthly = double.parse(subscription.priceMonthly);
      resultText = '\$${priceMonthly.toStringAsFixed(2)}   $periodStr';
>>>>>>> review
    } else {
      double priceYearly = double.parse(subscription.priceYearly);
      resultText = '\$${priceYearly.toStringAsFixed(2)}   $periodStr';
    }

    return resultText;
  }

  Future<void> buyCurrentSubsctiption() async {
    final currentSubId = _currentSubscriptionId();
<<<<<<< HEAD
    if (_purchaseInProcessId != null ||
        _isDataLoading() ||
        isSubscriptionPurchased(currentSubId!)) {
=======
    // final currentSubId = 'tv.bzabc.100kpoints';

    _purchaseInProcessId = null;

    if (_purchaseInProcessId != null) {
      return;
    }

    if (_isDataLoading()) {
      return;
    }

    if (isSubscriptionPurchased(currentSubId!)) {
>>>>>>> review
      return;
    }

    _purchaseInProcessId = currentSubId;

    final productDetails = _currentProductDetails();

    if (productDetails == null) {
      return;
    }

    late PurchaseParam purchaseParam;
    if (Platform.isAndroid) {
      purchaseParam = GooglePlayPurchaseParam(
          productDetails: productDetails, changeSubscriptionParam: null);
    } else {
      purchaseParam = PurchaseParam(
        productDetails: productDetails,
      );
    }

    _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    if (isSubscriptionPurchased(purchaseDetails.productID)) {
      return true;
    }

    Map<String, dynamic> androidData = {};
    if (purchaseDetails is GooglePlayPurchaseDetails) {
      androidData = {
        'sku': purchaseDetails.productID,
        'isAutoRenewing': purchaseDetails.billingClientPurchase.isAutoRenewing,
        'orderId': purchaseDetails.billingClientPurchase.orderId,
        'packageName': purchaseDetails.billingClientPurchase.packageName,
        'purchaseTime': purchaseDetails.billingClientPurchase.purchaseTime,
        'purchaseToken': purchaseDetails.billingClientPurchase.purchaseToken,
        'signature': purchaseDetails.billingClientPurchase.signature
      };
    }

    final _service = androidData.isNotEmpty
        ? _subscriptionRepository.buySubscriptionGooglePay(androidData)
        : _subscriptionRepository.buySubscriptionApplePay(
            purchaseDetails.productID,
            purchaseDetails.verificationData.serverVerificationData);

    var result = false;

    await callDataService(
      _service,
      onSuccess: (result) {
        result = true;
      },
      onError: (e) {
        StringBuffer buf = StringBuffer();
        if (e is BaseApiException && e.errors != null) {
          e.errors!.forEach((key, value) {
            buf.write('$value\n');
          });
        }

        if (buf.isNotEmpty) {
          showErrorMessage(buf.toString());
        } else if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    return result;
  }

  // Future<void> _listenToPurchaseUpdated(
  //     List<PurchaseDetails> purchaseDetailsList) async {
  //   for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
  //     if (purchaseDetails.status == PurchaseStatus.pending) {
  //       showLoading();
  //     } else {
  //       _hideLoadingIndicatorIfNeeded();
  //       if (purchaseDetails.status == PurchaseStatus.error) {
  //         _hideLoadingIndicatorIfNeeded();
  //         if (purchaseDetails.productID == _purchaseInProcessId) {
  //           _purchaseInProcessId = null;
  //         }
  //       } else if (purchaseDetails.status == PurchaseStatus.purchased ||
  //           purchaseDetails.status == PurchaseStatus.restored) {
  //         if (purchaseDetails.productID == _purchaseInProcessId) {
  //           final bool valid = await _verifyPurchase(purchaseDetails);
  //           _purchaseInProcessId = null;
  //           _getEnrollments(); //todo: //check
  //           if (valid) {
  //             //_getEnrollments();
  //           } else {
  //             return;
  //           }
  //         }
  //       }
  //
  //       if (Platform.isAndroid) {
  //         final InAppPurchaseAndroidPlatformAddition androidAddition =
  //             _inAppPurchase
  //                 .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
  //         await androidAddition.consumePurchase(purchaseDetails);
  //       }
  //       if (purchaseDetails.pendingCompletePurchase) {
  //         await _inAppPurchase.completePurchase(purchaseDetails);
  //       }
  //     }
  //   }
  // }
  Future<void> _listenToPurchaseUpdated(
      List<PurchaseDetails> purchaseDetailsList) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        showLoading();
      } else {
        _hideLoadingIndicatorIfNeeded();
        if (purchaseDetails.status == PurchaseStatus.error) {
          _hideLoadingIndicatorIfNeeded();
          if (purchaseDetails.productID == _purchaseInProcessId) {
            _purchaseInProcessId = null;
          }
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          if (purchaseDetails.productID == _purchaseInProcessId) {
            final bool valid = await _verifyPurchase(purchaseDetails);
            _purchaseInProcessId = null;
            _getEnrollments(); //todo: //check
            if (valid) {
              //_getEnrollments();
            } else {
              return;
            }
          }
        }

        if (Platform.isAndroid) {
          final InAppPurchaseAndroidPlatformAddition androidAddition =
              _inAppPurchase
                  .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
          await androidAddition.consumePurchase(purchaseDetails);
        }
        if (purchaseDetails.pendingCompletePurchase) {
          await _inAppPurchase.completePurchase(purchaseDetails);
          if (purchaseDetails.productID == _purchaseInProcessId) {
            _purchaseInProcessId = null;
          }
        }
      }
    }
  }
} //end of subscription controller class

class ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
      SKPaymentTransactionWrapper transaction, SKStorefrontWrapper storefront) {
    return true;
  }

  @override
  bool shouldShowPriceConsent() {
    return false;
  }
}

enum SubscriptionPeriod { month, year }
