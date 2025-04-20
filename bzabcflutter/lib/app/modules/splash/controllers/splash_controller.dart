import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/model/user_role.dart';
import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/network/request_headers.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:flutter/widgets.dart';

class SplashController extends BaseController {
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  int roleId = 0;

  SystemSounds systemSounds = Get.find<SystemSounds>();

  late RiveAnimationController animationController;
  late RequestHeaderInterceptor _requestHeader;

  @override
  void onInit() {
    zoneState = 0;

    super.onInit();

    _requestHeader = RequestHeaderInterceptor();
    animationController = CustomOneShotAnimation(
      'latest_begin',
      autoplay: true,
      mix: 2,
      onStart: () => systemSounds.playInitial(),
    );
  }

  @override
  void onHidden() {}

  @override
  void onReady() {
    super.onReady();

    _refreshToken();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  Future<void> _refreshToken() async {
    final startTS =
        DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond;
    final authorized = await _requestHeader.refreshToken();

    if (authorized) {
      final zoneStateStrValue =
          await _localStorage.secureStorageRead(key: 'zoneState');
      final zoneStateIntValue = int.tryParse(zoneStateStrValue);
      if (zoneStateIntValue != null) {
        zoneState = zoneStateIntValue;
      }

      final userRoleStrValue =
          await _localStorage.secureStorageRead(key: 'user_role');
      final userRoleIntValue = int.tryParse(userRoleStrValue);
      if (userRoleIntValue != null) {
        roleId = userRoleIntValue;
      }
    }

    final endTS =
        DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond;
    double delay = 3.0 - (endTS - startTS);
    if (delay < 0) {
      delay = 0;
    }

    Future.delayed(Duration(milliseconds: (delay * 1000).round()), () {
      String route;
      if (authorized && userResponse.isNotEmpty) {
        switch (userRoleIds[roleId]) {
          case UserRole.parents:
            if (zoneState == 2) {
              route = Routes.parentDashboard;
            } else if (zoneState == 3) {
              route = Routes.registerChooseCourse;
            } else {
              route = Routes.chooseZone;
            }
            break;
          case UserRole.students:
            route = Routes.kidsDashboard;
            break;
          case UserRole.teacher:
            isParent.value = false;
            route = Routes.teacherDashboard;
            break;
          default:
            route = Routes.chooseZone;
        }
      } else {
        deleteUserDataAndRouteToLanding();
        return;
      }
      Get.offAllNamed(route);
    });
  }
}

class CustomOneShotAnimation extends OneShotAnimation {
  T? _ambiguate<T>(T? value) => value;

<<<<<<< HEAD
  
=======
  @override
>>>>>>> review
  final VoidCallback? onStop;
  @override
  final VoidCallback? onStart;

  CustomOneShotAnimation(
    super.animationName, {
    super.mix,
    super.autoplay,
    this.onStop,
    this.onStart,
  }) {
    isActiveChanged.addListener(onActiveChanged);
  }

  @override
  void onActiveChanged() {
    isActive
        ? onStart?.call()
        : _ambiguate(WidgetsBinding.instance)
            ?.addPostFrameCallback((_) => onStop?.call());
  }
}
