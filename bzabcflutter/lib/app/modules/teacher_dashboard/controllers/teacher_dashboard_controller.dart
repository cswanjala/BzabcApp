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
import 'package:bzabcflutter/app/modules/messages/views/messages_home.dart';
import 'package:bzabcflutter/app/modules/messages/widgets/messages_list.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/views/messages_view.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/views/qr_code_scanner_view.dart';
import 'package:bzabcflutter/app/modules/subscriptions/views/subscriptions_nav.dart';
import 'package:bzabcflutter/app/modules/transactions/widget/transaction_view_container.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/view/widget/teacher_learners_view.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class TeacherDashboardController extends BaseController
    with GetSingleTickerProviderStateMixin {
  late TabController teacherTabController;
  var selectedPageIndex = 0.obs;
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  var isMessageActive = false.obs;

  var appBarTitleText = 'Dashboard'.obs;

  iconAssetPath(String icon) {
    return 'assets/icons/$icon.png';
  }

  Map<String, Widget> iconScreenMap2 = {
    'dashboard': TeacherLearnersView(),
    'messages': MessagesView(),
    'downloads': DownloadsView(),
    'magiclogin': QRCodeScannerView()
  };

  getAppBarTitleText(var className) {
    switch (className.runtimeType) {
      case TeacherLearnersView:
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
      case MessagesList:
        return "Messages";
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

    teacherTabController.animateTo(index,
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
  List<String> navBarAssets = [
    "messages",
    "downloads",
    "magiclogin",
  ];
  RxInt selectedIndex = 0.obs;
  updatePage(int index) {}
  List<Widget> riveWidgets() {
    List<String> pagesList = iconScreenMap2.keys.toList();
    return List.generate(navBarAssets.length, (index) {
      int updatedIndex = index + 1;
      return SizedBox(
        height: 12.h,
        width: 17.h,
        child: RiveAnimation.asset(
          'assets/rive/icons/${pagesList[updatedIndex]}.riv',
          fit: BoxFit.contain,
          controllers: [navLoadControllers[index], navTouchControllers[index]],
          onInit: (_) async {
            navLoadControllers[index].isActive = false;
            navTouchControllers[index].isActive = false;

            await Future.delayed(
              Duration(seconds: index),
            );
            navLoadControllers[index].isActive = true;
          },
        ),
      );
    });
  }

  BottomNavigationBar bottomNavBar() {
    return BottomNavigationBar(
      backgroundColor: AppColors.appBarColor,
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
    iconScreenMap2.keys.toList();

    switch (index) {
      case 0:
        Get.toNamed(Routes.messagesTabs);
        break;
      case 1:
        Get.toNamed(Routes.downloadsNav);
        break;
      case 2:
        Get.toNamed(Routes.qrCodeScan);
        break;
      default:
        break;
    }
  }

  String capitalizeFirstLetter(String string) {
    return '${string[0].toUpperCase()}${string.substring(1)}';
  }

  @override
  void onInit() {
    loadRiveControllers();
    teacherTabController =
        TabController(vsync: this, length: iconScreenMap2.length);

    _localStorage.secureStorageWrite(key: 'zoneState', value: "2");
    teacherTabController.addListener(() {
      if (teacherTabController.index == 0) {
        heading.value = AppStrings.adultZone.tr;
      } else {
        heading.value = AppStrings.learnerZone.tr;
      }
    });
    super.onInit();
  }

  void disposeRiveControllers() {
    for (int i = 0; i < navBarAssets.length; i++) {
      navLoadControllers[i].dispose();
      navTouchControllers[i].dispose();
    }
  }

  @override
  void onClose() {
    disposeRiveControllers();
    teacherTabController.dispose();
    selectedPageIndex.close();
    isMessageActive.close();
    appBarTitleText.close();
    heading.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }
}
