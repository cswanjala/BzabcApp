import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/modules/alerts/views/alerts_view.dart';
import 'package:bzabcflutter/app/modules/announcements/views/assignment_view.dart';
import 'package:bzabcflutter/app/modules/assignments/views/assignment_view.dart';
import 'package:bzabcflutter/app/modules/downloads/views/downloads_view.dart';
import 'package:bzabcflutter/app/modules/edit_learner_profile/views/edit_learner_profile_page.dart';
import 'package:bzabcflutter/app/modules/enrollments/views/enrollments_view.dart';
import 'package:bzabcflutter/app/modules/learners/widget/learners_nav_menu.dart';
import 'package:bzabcflutter/app/modules/messages/views/messages_home.dart';
import 'package:bzabcflutter/app/modules/messages/widgets/messages_list.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/views/messages_view.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/views/qr_code_scanner_view.dart';
import 'package:bzabcflutter/app/modules/subscriptions/views/subscriptions_nav.dart';
import 'package:bzabcflutter/app/modules/subscriptions/widget/check_user_sub.dart';
import 'package:bzabcflutter/app/modules/transactions/views/transactions_view.dart';
import 'package:bzabcflutter/app/modules/transactions/widget/transaction_view_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class ParentDashboardController extends BaseController with GetSingleTickerProviderStateMixin {
  late TabController parentTabController;
  var selectedPageIndex = 0.obs;
  final PreferenceManager _localStorage = Get.find(tag: (PreferenceManager).toString());
  var isMessageActive = false.obs;
  var appBarTitleText = 'Dashboard'.obs;
  final subHelp = SubscriptionHelper();
  List<RiveAnimationController> navTouchControllers = [];
  List<RiveAnimationController> navLoadControllers = [];
  List<StateMachineController?> navIconsControllers = [];
  List<dynamic> navTriggers = [];
  RxInt selectedIndex = 0.obs;
  var heading = AppStrings.adultZone.tr.obs;

  Map<String, Widget> iconScreenMap2 = {
    'dashboard': MyLearnersView(),
    'enrollments': EnrollmentsView(),
    'messages': MessagesView(),
    'subscriptions': SubscriptionsView(),
    'transactions': TransactionsView(),
    'downloads': DownloadsView(),
    'magiclogin': QRCodeScannerView()
  };

<<<<<<< HEAD
  getAppBarTitleText(var className) {
    switch (className.runtimeType) {
      case MyLearnersView:
        return "My Learner";
      case EnrollmentsView:
        return "Enrollments";
      case TransactionViewContainer:
        return "Transactions";
      case SubscriptionsView:
        return "Subscriptions";
      case EditLearnerProfilePage:
        return "Edit Learner Profile";
      case MessagesHome:
        return "Messsages";
      case MessagesView:
        return "Maessages";
      case MessagesList:
        return "Messagses";
      case AlertsView:
        return "Alerts";
      case AnnouncementsView:
        return "Announcments";
      case AssignmentView:
        return "Assignments";
      default:
        return "My Learner";
    }
  }

  forwardActionToPage(int index, dynamic page) {
    appBarTitleText.value = getAppBarTitleText(page);

    parentTabController.animateTo(index,
        duration: const Duration(microseconds: 60), curve: Curves.ease);
  }

  var heading = AppStrings.adultZone.tr.obs;
  @override
  void loadRiveControllers() {
    for (int index = 0; index < navBarAssets.length; index++) {
      navLoadControllers
          .add(OneShotAnimation('Anim_load_${navBarAssets[index]}'));
      navTouchControllers
          .add(OneShotAnimation('Anim_touch_${navBarAssets[index]}'));
    }
  }

  List<RiveAnimationController> navTouchControllers = [];
  List<RiveAnimationController> navLoadControllers = [];
  List<StateMachineController?> navIconsControllers = [];
  List<dynamic> navTriggers = [];

=======
>>>>>>> review
  List<String> navBarAssets = [
    "enrollments",
    "messages",
    "subscriptions",
    "transactions",
    "downloads",
    "magic-login",
  ];

  Map<String, String> navIconsStateMachines = {
    'enrollments-icon-admin': 'state_machine_enrol_admin',
    'messages-icon-admin': 'state_machine_msg_admin',
    'subscriptions-icon-admin': 'state_machine_sub_admin',
    'transactions-icon-admin': 'state_machine_trans_admin',
    'downloads-icon-admin': 'sm_down_admin',
    'magic-login-admin': 'state_machine_qr',
  };

<<<<<<< HEAD
  RxInt selectedIndex = 0.obs;
  updatePage(int index) {}
  List<Widget> riveWidgets() {
    // List<String> pagesList = iconScreenMap2.keys.toList();
    List<String> navRiveAssets = navIconsStateMachines.keys.toList();
    return List.generate(navRiveAssets.length, (index) {
      // int updatedIndex = index + 1;
      String riveIcon = navRiveAssets[index];
      return SizedBox(
        height: 12.h,
        width: 17.h,
        child: RiveAnimation.asset(
          'assets/rive/icons/$riveIcon.riv',
          fit: BoxFit.contain,
          // controllers: [navLoadControllers[index], navTouchControllers[index]],
          onInit: (Artboard artboard) {
            var riveCtrl = StateMachineController.fromArtboard(
                artboard, _stateMachineFromIcon(riveIcon));
            // riveCtrl!.isActive = false;
            artboard.addController(riveCtrl!);
            navIconsControllers.add(riveCtrl);
            var riveTrigger = riveCtrl.findInput('trigger_icon');

            navTriggers.add(riveTrigger);

            // riveTrigger.fire();
            // riveDownload = rive
            // Future.delayed(
            //   Duration(seconds: (2 + index)),
            // ).then((value) {
            // });
          },
        ),
      );
    });
  }

  String _stateMachineFromIcon(icon) {
    String? stateMachine = navIconsStateMachines[icon];
    return stateMachine ?? 'state_machine_enrol_admin';
  }

  BottomNavigationBar bottomNavBar() {
    return BottomNavigationBar(
      items: List.generate(
        navBarAssets.length,
        (index) {
          return BottomNavigationBarItem(
            backgroundColor: AppColors.appBarColor,
            icon: riveWidgets()[index],
            label: '',
          );
        },
      ),
      onTap: (index) async {
        onNavWidgetTapped(index);
      },
    );
  }

  void onNavWidgetTapped(int index) async {
    // List<String> pagesList = iconScreenMap2.keys.toList();

    // ignore: unused_local_variable
    for (var element in navTriggers.toList()) {
      if (navTriggers.length > index) {
        if (navTriggers[index] is SMITrigger) {
          var navBoolAnimationTrigger = navTriggers[index] as SMITrigger;
          navBoolAnimationTrigger.fire();
=======
  @override
  void onInit() {
    super.onInit();
    try {
      subHelp.initialize();
      showBaseWidgets.value = true;
      loadRiveControllers();
      parentTabController = TabController(vsync: this, length: iconScreenMap2.length);
      _localStorage.secureStorageWrite(key: 'zoneState', value: "2");
      parentTabController.addListener(() {
        if (parentTabController.index == 0) {
          heading.value = AppStrings.adultZone.tr;
        } else {
          heading.value = AppStrings.learnerZone.tr;
>>>>>>> review
        }
      });
    } catch (e) {
      print('Error initializing ParentDashboardController: $e');
      Get.snackbar('Error', 'An error occurred during initialization');
    }
<<<<<<< HEAD
    switch (index) {
      case 0:
        Future.delayed(
          const Duration(seconds: 1),
        ).then((value) {
          Get.toNamed(Routes.enrollments);
        });
        break;
      case 1:
        Future.delayed(
          const Duration(seconds: 1),
        ).then((value) {
          Get.toNamed(Routes.messagesTabs);
        });
        break;
      case 2:
        Future.delayed(
          const Duration(seconds: 1),
        ).then((value) {
          subHelp.sendToSub();
        });
        break;
      case 3:
        Future.delayed(
          const Duration(seconds: 1),
        ).then((value) {
          Get.toNamed(Routes.transactions);
        });

        break;
      case 4:
        Future.delayed(
          const Duration(seconds: 1),
        ).then((value) {
          Get.toNamed(Routes.downloadsNav);
        });

        break;
      case 5:
        Future.delayed(
          const Duration(seconds: 1),
        ).then((value) {
          Get.toNamed(Routes.qrCodeScan);
        });
        break;
      default:
        break;
=======
  }

  @override
  void onClose() {
    try {
      disposeRiveControllers();
      parentTabController.dispose();
      selectedPageIndex.close();
      isMessageActive.close();
      appBarTitleText.close();
      heading.close();
    } catch (e) {
      print('Error closing ParentDashboardController: $e');
    }
    super.onClose();
  }

  void disposeRiveControllers() {
    try {
      for (int i = 0; i < navBarAssets.length; i++) {
        navLoadControllers[i]?.dispose();
        navTouchControllers[i]?.dispose();
      }
    } catch (e) {
      print('Error disposing Rive controllers: $e');
    }
  }

  void loadRiveControllers() {
    try {
      for (int index = 0; index < navBarAssets.length; index++) {
        navLoadControllers.add(OneShotAnimation('Anim_load_${navBarAssets[index]}'));
        navTouchControllers.add(OneShotAnimation('Anim_touch_${navBarAssets[index]}'));
      }
    } catch (e) {
      print('Error loading Rive controllers: $e');
>>>>>>> review
    }
  }

  String capitalizeFirstLetter(String string) {
    return '${string[0].toUpperCase()}${string.substring(1)}';
  }

  String getAppBarTitleText(var className) {
    try {
      switch (className.runtimeType) {
        case MyLearnersView:
          return "My Learner";
        case EnrollmentsView:
          return "Enrollments";
        case TransactionViewContainer:
          return "Transactions";
        case SubscriptionsView:
          return "Subscriptions";
        case EditLearnerProfilePage:
          return "Edit Learner Profile";
        case MessagesHome:
          return "Messages";
        case MessagesView:
          return "Messages";
        case MessagesList:
          return "Messages";
        case AlertsView:
          return "Alerts";
        case AnnouncementsView:
          return "Announcements";
        case AssignmentView:
          return "Assignments";
        default:
          return "My Learner";
      }
    } catch (e) {
      print('Error getting app bar title text: $e');
      return "My Learner";
    }
  }

  void forwardActionToPage(int index, dynamic page) {
    try {
      appBarTitleText.value = getAppBarTitleText(page);
      parentTabController.animateTo(index, duration: const Duration(microseconds: 60), curve: Curves.ease);
    } catch (e) {
      print('Error forwarding action to page: $e');
    }
  }

  BottomNavigationBar bottomNavBar() {
    try {
      return BottomNavigationBar(
        items: List.generate(
          navBarAssets.length,
              (index) {
            return BottomNavigationBarItem(
              backgroundColor: AppColors.appBarColor,
              icon: riveWidgets()[index],
              label: '',
            );
          },
        ),
        onTap: (index) async {
          onNavWidgetTapped(index);
        },
      );
    } catch (e) {
      print('Error building bottom navigation bar: $e');
      return BottomNavigationBar(items: []);
    }
  }

  void onNavWidgetTapped(int index) async {
    try {
      iconScreenMap2.keys.toList();
      for (var element in navTriggers.toList()) {
        if (navTriggers.length > index) {
          if (navTriggers[index] is SMITrigger) {
            var navBoolAnimationTrigger = navTriggers[index] as SMITrigger;
            navBoolAnimationTrigger.fire();
          }
        }
      }
      switch (index) {
        case 0:
          await Future.delayed(const Duration(seconds: 1));
          Get.toNamed(Routes.Enrollments);
          break;
        case 1:
          await Future.delayed(const Duration(seconds: 1));
          Get.toNamed(Routes.MessagesTabs);
          break;
        case 2:
          await Future.delayed(const Duration(seconds: 1));
          subHelp.sendToSub();
          break;
        case 3:
          await Future.delayed(const Duration(seconds: 1));
          Get.toNamed(Routes.Transactions);
          break;
        case 4:
          await Future.delayed(const Duration(seconds: 1));
          Get.toNamed(Routes.DownloadsNav);
          break;
        case 5:
          await Future.delayed(const Duration(seconds: 1));
          Get.toNamed(Routes.qrCodeScan);
          break;
        default:
          break;
      }
    } catch (e) {
      print('Error handling navigation widget tap: $e');
    }
  }

  String _stateMachineFromIcon(String icon) {
    try {
      return navIconsStateMachines[icon] ?? 'state_machine_enrol_admin';
    } catch (e) {
      print('Error getting state machine from icon: $e');
      return 'state_machine_enrol_admin';
    }
  }

  List<Widget> riveWidgets() {
    try {
      return List.generate(navBarAssets.length, (index) {
        String riveIcon = navBarAssets[index];
        return SizedBox(
          height: 12.h,
          width: 17.h,
          child: RiveAnimation.asset(
            'assets/rive/icons/$riveIcon.riv',
            fit: BoxFit.contain,
            onInit: (Artboard artboard) {
              try {
                var riveCtrl = StateMachineController.fromArtboard(artboard, _stateMachineFromIcon(riveIcon));
                artboard.addController(riveCtrl!);
                navIconsControllers.add(riveCtrl);
                var riveTrigger = riveCtrl.findInput('trigger_icon');
                navTriggers.add(riveTrigger);
              } catch (e) {
                print('Error initializing Rive animation: $e');
              }
            },
          ),
        );
      });
    } catch (e) {
      print('Error generating Rive widgets: $e');
      return [];
    }
  }

  @override
  void onHidden() {
    // TODO: implement onHidden
  }
}
