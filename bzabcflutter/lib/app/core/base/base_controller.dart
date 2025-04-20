import 'dart:async';
import 'package:bzabcflutter/app/core/model/user_role.dart';
import 'package:bzabcflutter/app/core/utils/pusher_utils.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source_impl.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:pusher_client_fixed/pusher_client_fixed.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

import 'package:super_tooltip/super_tooltip.dart';
import 'package:url_launcher/url_launcher.dart';

import '/app/core/model/page_state.dart';
import '/app/network/exceptions/api_exception.dart';
import '/app/network/exceptions/app_exception.dart';
import '/app/network/exceptions/json_format_exception.dart';
import '/app/network/exceptions/network_exception.dart';
import '/app/network/exceptions/not_found_exception.dart';
import '/app/network/exceptions/service_unavailable_exception.dart';
import '/app/network/exceptions/unauthorize_exception.dart';
import '/flavors/build_config.dart';

abstract class BaseController extends FullLifeCycleController
    with FullLifeCycleMixin {
  final Logger logger = BuildConfig.instance.config.logger;

  Rx<String> passwordValue = "".obs;

  final showBaseWidgets = true.obs;
  final isProfileEditable = true.obs;
  final logoutController = false.obs;
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());
  final isParent = true.obs;
  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());
  PusherUtils pusherCtrl = Get.find<PusherUtils>();
  Channel? channel;

  List<UserResponse> get userResponse {
    return authUserResponse == null ? [] : [authUserResponse!];
  }

  var childResponse = [].obs;

  UserResponse? get authUserResponse {
    return _localDataSource.getAuthUserResponse();
  }

  //Reload the page
  final _refreshController = false.obs;

  refreshPage(bool refresh) => _refreshController(refresh);

  //Controls page state
  final _pageSateController = PageState.pageStateDefault.obs;

  PageState get pageState => _pageSateController.value;

  updatePageState(PageState state) => _pageSateController(state);

  resetPageState() => _pageSateController(PageState.pageStateDefault);

  showLoading() => updatePageState(PageState.loading);

  hideLoading() => resetPageState();

  bool fetchUser = true;
  var userID = 0.obs;
  var childId = 0.obs;
  final Rx<int> _zoneState = 0.obs;

  int get zoneState => _zoneState.value;

  set zoneState(int value) => _zoneState.value = value;

  showMessage(String msg, {int duration = 4}) {
    showErrorMessage(msg, duration: duration);
  }

  showErrorMessage(String msg, {int duration = 4}) {
    final snackBar = SnackBar(
      content: Text(msg),
      duration: Duration(seconds: duration),
    );

    ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
    ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
  }

  showSuccessMessage(String msg, {int duration = 4}) {
    final snackBar = SnackBar(
      elevation: 12.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          16.0,
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.colorPrimaryGreen,
      width: Get.width / 2,
      padding: const EdgeInsets.all(15.0),
      duration: Duration(seconds: duration),
      content: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            const WidgetSpan(
              child: Icon(
                Icons.check_circle,
                size: 30.0,
                color: AppColors.white,
              ),
            ),
            TextSpan(
              text: msg,
              style: TextStyle(fontSize: 16.5.sp),
            ),
          ],
        ),
      ),
    );
    ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
    });
  }

  final Box userResponseBox = Get.find<Box>(tag: userResponseBoxConst);
  late RiveAnimationController mylearnersLoadController,
      mylearnersTouchController,
      courseFilterHideController,
      courseFilterRevealController,
      courseFilterLoadController,
      groupMessageController,
      messageController,
      assignmentController,
      cautionController,
      announcementsController,
      addAssignmentController;

  late RiveAnimationController? reportLoadController;
  late RiveAnimationController reportTouchController;
  late RiveAnimationController treasureLoadController;
  late RiveAnimationController treasureTouchController;
  late RiveAnimationController edituserTouchController;
  late RiveAnimationController edituserLoadController;

  void loadRiveControllers() {
    reportLoadController = OneShotAnimation('anim_load_reports');
    reportTouchController = OneShotAnimation('anim_touch_reports');
    treasureLoadController = OneShotAnimation('Anim_load_treasure');
    treasureTouchController = OneShotAnimation('Anim_touch_treasure');
    edituserLoadController = OneShotAnimation('Anim_load_edituser');
    edituserTouchController = OneShotAnimation('Anim_touch_edituser');
    mylearnersLoadController = OneShotAnimation('Anim_load_mylearners');
    mylearnersTouchController = OneShotAnimation('Anim_touch_mylearners');
    courseFilterLoadController = OneShotAnimation('Anim_filter_idle');
    courseFilterHideController = OneShotAnimation('Anim_Touch_Hide');
    courseFilterRevealController = OneShotAnimation('Anim_Touch_Reveal');
    groupMessageController = OneShotAnimation('Anim_touch_name');
    messageController = OneShotAnimation('Anim_touch_name');
    assignmentController = OneShotAnimation('Anim_touch_name');
    cautionController = OneShotAnimation('Anim_touch_name');
    announcementsController = OneShotAnimation('Anim_touch_name');
    addAssignmentController = OneShotAnimation('Anim_touch_name');
    for (int index = 0; index < messageViewRiveIcons.length; index++) {
      messagesViewRiveControllers.add(OneShotAnimation('Anim_touch_name'));
    }
  }

  bool isUserRole(UserRole userRole) {
    for (UserResponse user in userResponse) {
      for (Roles role in user.roles) {
        if (userRole == userRoleIds[role.roleId]) {
          return true;
        }
      }
    }

    return false;
  }

  Widget editUserRiveIcon() {
    return RiveAnimation.asset(
      'assets/rive/icons/edit-user-round-inverted.riv',
      onInit: (Artboard artboard) {
        final controller = StateMachineController.fromArtboard(
            artboard, 'state_machine_invertedEU');
        artboard.addController(controller!);
        SMITrigger editTrigger =
            controller.findInput<bool>('trigger_icon') as SMITrigger;
        editTrigger.fire();
      },
    );
  }

  Widget questionRiveIcon() {
    return RiveAnimation.asset(
      'assets/rive/icons/question-circle-icon.riv',
      onInit: (Artboard artboard) {
        final controller = StateMachineController.fromArtboard(
            artboard, 'state_machine_questioncircle');
        artboard.addController(controller!);
        SMITrigger editTrigger =
            controller.findInput<bool>('trigger_icon') as SMITrigger;
        editTrigger.fire();
      },
    );
  }

  // activateRiveDelays() {
  //   Timer.periodic(Duration(seconds: 11), (timer) {
  //     //  treasureLoadController.isActive = true;
  //     treasureLoadController.isActive = true;
  //   });
  //   Timer.periodic(Duration(seconds: 10), (timer) {
  //     //  treasureLoadController.isActive = true;
  //     reportLoadController!.isActive = true;
  //   });
  // }

  void getStudentList() {}

  @override
  void onInit() {
    super.onInit();
    loadRiveControllers();
    // activateRiveDelays();
    getUserResponse();
  }

  @override
  void onDetached() {
    if (kDebugMode) {
      print('### <$runtimeType> Controller - onDetached called');
    }
  }

  // Mandatory
  @override
  void onInactive() {
    if (kDebugMode) {
      print('### <$runtimeType> Controller - onInactive called');
    }
  }

  // Mandatory
  @override
  void onPaused() {
    if (kDebugMode) {
      print('### <$runtimeType> Controller - onPaused called');
    }
  }

  // Mandatory
  @override
  void onResumed() {
    if (kDebugMode) {
      print('### <$runtimeType> Controller - onResumed called');
    }
  }

  // showToottip
  void showToolTip(BuildContext context, String errorMsg) {
    SuperTooltipController tooltipController = SuperTooltipController();

    SuperTooltip(
      controller: tooltipController,
      popupDirection: TooltipDirection.down,
      arrowTipDistance: 10.0,
      // containsBackgroundOverlay: false,
      // maxWidth: 250,
      backgroundColor: AppColors.pageBackground,
      borderColor: AppColors.darkBlue,
      arrowBaseWidth: 15,
      arrowLength: 15,
      content: Material(
          color: AppColors.pageBackground,
          child: Text(
            errorMsg,
            softWrap: true,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                letterSpacing: 0.8,
                height: 1.4),
          )),
    );

    tooltipController.showTooltip();

    // close tooltip after 2 seconds
    Future.delayed(const Duration(milliseconds: 1800))
        .then((value) => tooltipController.hideTooltip());
  }

  // ignore: long-parameter-list
  dynamic callDataService<T>(
    Future<T> future, {
    Function(Exception exception)? onError,
    Function(T response)? onSuccess,
    Function? onStart,
    Function? onComplete,
  }) async {
    Exception? _exception;

    //  onStart == null ? showLoading() : onStart();

    try {
      final T response = await future;

      if (onSuccess != null) onSuccess(response);

      onComplete == null ? hideLoading() : onComplete();

      return response;
    } on ServiceUnavailableException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on UnauthorizedException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on TimeoutException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message ?? 'Timeout exception');
    } on NetworkException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on JsonFormatException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on NotFoundException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on ApiException catch (exception) {
      _exception = exception;
    } on AppException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } catch (error) {
      _exception = AppException(message: "$error");
      logger.e("Controller>>>>>> error $error");
    }

    if (onError != null) {
      onError(_exception);
    }

    onComplete == null ? hideLoading() : onComplete();
  }

  getUserResponse() async {
    if (fetchUser) {
      String? userId = await _localStorage.secureStorageRead(key: 'user_id');
      String? studentUserId =
          await _localStorage.secureStorageRead(key: 'student_user_id');

      String? getZoneState =
          await _localStorage.secureStorageRead(key: 'zoneState');
      if (getZoneState != "") {
        zoneState = int.parse(getZoneState);
      }

      if (userId != "" &&
          _localDataSource.containsUserResponse(userId.toInt())) {
        UserResponse response =
            _localDataSource.getUserResponse(userId.toInt());
        _localDataSource.setAuthUserResponse(response);

        try {
          channel = await pusherCtrl
              .subscribeEvent('private-user.messenger.$userId');
        } catch ($e) {
          if (kDebugMode) {
            print($e.toString());
          }
        }

        // ever(newMessage,
        //     (String event) => print("Event in CONTROLLER ${event}"));
      }

      if (studentUserId != "" &&
          _localDataSource.containsUserResponse(studentUserId.toInt())) {
        UserResponse response2 =
            _localDataSource.getUserResponse(studentUserId.toInt());
        childResponse.clear();
        _localDataSource.setAuthUserResponse(response2);
        childResponse.add(response2);
      }
    }
  }

  deleteUserDataAndRouteToLanding() {
    _localStorage.secureStorageDeleteAuthDataExeptRememberMe().then((value) {
      _localDataSource.deleteUserResponses();
      Get.offAllNamed(Routes.landing);
    });
  }

  deleteTokenAndLogout() {
    _localStorage.secureStorageDeleteAuthDataExeptRememberMe().then((value) {
      _localDataSource.deleteUserResponses();
      Get.offAllNamed(Routes.landing);
    });
  }

  logout(BuildContext context) {
    showConfirmDialogCustom(context,
        title: "Do you want to Logout from App",
        dialogType: DialogType.CONFIRMATION,
        onCancel: (p0) {}, onAccept: (p0) {
      deleteTokenAndLogout();
    });
  }

  Future<void> launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  closeRiveControllers() {
    // reportLoadController!.dispose();
    // reportTouchController.dispose();
    // treasureLoadController.dispose();
    // treasureTouchController.dispose();
    edituserTouchController.dispose();
    edituserLoadController.dispose();
  }

  @override
  void onClose() {
    closeRiveControllers();
    _refreshController.close();
    _pageSateController.close();
    // childResponse.close(); commented out temp
    userID.close();
    childId.close();
    logoutController.close();
    passwordValue.close();

    super.onClose();
  }

  List<String> messageViewRiveIcons = [
    'messaging_group_icon',
    'messaging_dm_icon',
    'messaging_assignments_icon',
    'messaging_alert_icon',
    'messaging_annoucement_icon',
  ];

  Map<String, String> messagesRiveIcons = {
    'messaging_group_icon': 'stateMachine_Group_icon',
    'messaging_dm_icon': 'stateMachine_DM_icon',
    'messaging_assignments_icon': 'stateMachine_Assign_icon',
    'messaging_alert_icon': 'stateMachine_Alert_icon',
    'messaging_annoucement_icon': 'stateMachine_Announce_icon',
  };

  List<RiveAnimationController> messagesViewRiveControllers = [];

  List<dynamic> messagesSMI = [];
  List<SMINumber> messagesCounter = [];
  List<SMIBool> messagesAlerts = [];
  Map<int, Rx<int>> notificationCounter = {};
  List<StateMachineController?> riveControllers = [];

  //set the message notification for each index
  setMessageNotificationNumber(int index, Rx<int> notificationNumber) {
    // notificationCounter[index] = notificationNumber;
    // messagesCounter[index].value = notificationNumber.value.toDouble();
    if (messagesCounter.length > index) {
      if (kDebugMode) {
        print(
          "I was setting up ${notificationNumber.value.toString()} for index: $index:: ${messagesSMI[index]?.name}");
      }
      messagesSMI[index]?.fire();
      messagesAlerts[index].value = true;
    }
    String dar = notificationNumber.value.toString();
    messagesCounter[index].value = dar.length.toDouble();
    if (notificationNumber.value > 0 && dar.isNotEmpty) {
      messagesCounter[index].value = dar.length.toDouble();
      messagesCounter[index].change(dar.length.toDouble());
      messagesCounter[index].value = dar.length.toDouble();
      messagesSMI[index]?.fire();
    }
  }

  Widget counterPositioned(int index, Rx<int> notificationNumber, Size size) {
    final noticeCount = notificationNumber.value.toString();
    const ra = 176 / 60; // aspect ratio of Rive
    final rh = size.width / ra;
    final fontSize = 0.27 * rh;
    final topPadding = (size.height - rh) * 0.5 + rh * 0.04;

    double leftPadding = 0;

    if (notificationNumber.value > 0 && noticeCount.isNotEmpty) {
      final positionControl = riveControllers[index];
      final countTo = noticeCount.length.toDouble();
      SMINumber _counterInput =
          positionControl!.findInput<double>('counter10s') as SMINumber;
      _counterInput.value = countTo;

      if (countTo == 1) leftPadding = size.width * 0.124;
      if (countTo == 2) leftPadding = size.width * 0.063;
      if (countTo == 3) leftPadding = size.width * 0.01;
    }

    return Container(
      padding: EdgeInsets.only(top: topPadding, left: leftPadding),
      child: Text(
        "${notificationNumber.value}",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontFamily: "Arial",
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  List<Widget> messageRiveWidgets() {
    List<String> riveIcons = messagesRiveIcons.keys.toList();
    List<String> riveSM = messagesRiveIcons.values.toList();
    return List.generate(riveIcons.length, (index) {
      return SizedBox(
        // height: isMobile ? 35.h : 75.hTab,
        // margin: EdgeInsets.symmetric(
        //   vertical: 4.0,
        //   horizontal: 6.0,
        // ),
        width: double.maxFinite,
        child: RiveAnimation.asset(
          'assets/rive/icons/${riveIcons[index]}.riv',
          fit: BoxFit.fitWidth,
          alignment: Alignment.center,
          // controllers: [messagesViewRiveControllers[index]],
          onInit: (Artboard artboard) {
            final iconCtrl =
                StateMachineController.fromArtboard(artboard, riveSM[index]);
            artboard.addController(iconCtrl!);
            // Get a reference to the "bump" state machine input
            riveControllers.add(iconCtrl);
            // StateMachineComponents<StateMachineLayer>();
            SMITrigger messageTrigger =
                iconCtrl.findInput<bool>('trigger_icon') as SMITrigger;

            messagesSMI.add(messageTrigger);
            messageTrigger.fire();

            SMINumber _counterInput =
                iconCtrl.findInput<double>('counter10s') as SMINumber;
            _counterInput.value = 0;
            messagesCounter.add(_counterInput);

            SMIBool _alarmInput =
                iconCtrl.findInput<bool>('isAlarm') as SMIBool;
            _alarmInput.value = false;
            messagesAlerts.add(_alarmInput);

          },
        ),
      );
    });
  }
}
