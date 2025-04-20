
// ignore_for_file: use_build_context_synchronously

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/model/user_role.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_actions_view.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_avatar_view.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/unauthorize_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class KidsDashboardController extends BaseController {
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final StudentCoursesRepository _studentClassroomRepository =
      Get.find(tag: (StudentCoursesRepository).toString());

  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final MessagesRepository _messagesRepository =
      Get.find(tag: (MessagesRepository).toString());

  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());

  final pagingController = PagingController();
  var classrooms = <Classrooms>[].obs;
  var assignments = <GetMessageResponse>[].obs;

  late Classrooms selectedClassroom;
  var showCoursesTab = true.obs;

  var tvImages = [
    'bzabc_whats_your_name_1.png',
    'moviecover_15.png',
    'moviecover_74.png',
    'moviecover_286.png'
  ].obs;

  var gamesImages = [
    'rabbitrun_play.png',
    'spiderattack_thumbnail.png',
    'nimbleben_thumb.png',
    'mummycandies_thumbnail.png'
  ].obs;

  StudentClassRoomsResponse? _studentClassRoomsResponse;
  var isClassroomAutomated = true.obs;

  final userRewardsData = Rxn<UserRewardsData?>();

  Function? onGlobalStopClicked;

  var isFirstTime = false.obs;
  List<String> pagesList = [];
  List<String> iconStateMachines = [];
  List<dynamic> navTriggers = [];
  List<dynamic> navTriggersTab = [];

  @override
  void onInit() {
    super.onInit();
    // zoneState = 1;
    _localStorage.secureStorageWrite(key: 'zoneState', value: "1");

    getClassroom();
    kidOnBoardingCheck();
    _getAssignment();
  }

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    classrooms.close();
    showCoursesTab.close();
    super.onClose();
  }

  iconAssetPath(String icon) {
    return 'assets/icons/$icon.png';
  }

  Map<String, String> iconScreenMap = {
    'home-icon-learners': "state_machine_home",
    'qr-icon-learners': "state_machine_qr",
    'autoguide-icon-learners': "state_machine_autoguide",
    'messages-icons-leaners': "state_machine_messages",
    'course-icon-learners': "state_machine_coursemenu",
    'stop-icon-learners': "state_machine_stop"
  };

  Map<String, String> iconScreenMapTablet = {
    'home-icon-learners': "state_machine_home",
    'autoguide-icon-learners': "state_machine_autoguide",
    'course-icon-learners': "state_machine_coursemenu",
    'qr-icon-learners': "state_machine_qr",
    'messages-icons-leaners': "state_machine_messages",
    'stop-icon-learners': "state_machine_stop"
  };

  RxInt selectedIndex = 0.obs;
  updatePage(int index) {}
  List<Widget> riveWidgets() {
    return List.generate(pagesList.length, (index) {
      return SizedBox(
        height: ScreenHelpers.isTablet ? 12.h : double.maxFinite,
        width: ScreenHelpers.isTablet ? 17.h : double.maxFinite,
        child: RiveAnimation.asset(
          'assets/rive/icons/${pagesList[index]}.riv',
          fit: BoxFit.contain,
          onInit: (Artboard artboard) {
            final menuBtnCtrl = StateMachineController.fromArtboard(
                artboard, iconStateMachines[index]);
            artboard.addController(menuBtnCtrl!);
            // Get a reference to the "bump" state machine input
            final reportTrigger =
                menuBtnCtrl.findInput<bool>('trigger_icon') as SMITrigger;

            navTriggers.add(reportTrigger);
            reportTrigger.fire();
          },
        ),
      );
    });
  }

  setGlobalStopClicked({Function? onGlobalStop}) {
    onGlobalStopClicked = onGlobalStop;
  }

  BottomNavigationBar bottomNavBar(BuildContext context) {
    pagesList = iconScreenMapTablet.keys.toList();
    iconStateMachines = iconScreenMapTablet.values.toList();
    return BottomNavigationBar(
      items: List.generate(
        pagesList.length,
        (index) {
          return BottomNavigationBarItem(
            backgroundColor: AppColors.appBarColor,
            icon: riveWidgets()[index],
            label: '',
          );
        },
      ),
      onTap: (index) async {
        onNavWidgetTapped(index, context, onGlobalStopClicked);
      },
    );
  }

  Widget sideNavBar({UserResponse? user, Function? onStopClicked}) {
    pagesList = iconScreenMap.keys.toList();
    iconStateMachines = iconScreenMap.values.toList();

    const kScale = 0.8;
    final avatarWidth = 39.h * kScale;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      mainAxisSize: MainAxisSize.max,
      children: [
        user != null
            ? KidsDashboardAvatarView(
                maxSize: Size(avatarWidth, 30.h), user: user)
            : Container(),
        KidsDashboardActionsView(
          maxSize: Size(avatarWidth, 70.h * kScale),
          onTapItem: (action) => {handleAction(action)},
        )
      ],
    );
  }

  Widget popUpMobile(context, {Function? onStopClicked}) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.symmetric(
        horizontal: (2.25.h + 2.576.h),
      ),
      padding:
          EdgeInsets.only(top: ScreenHelpers.isSmallMobile ? 3.576.h : 2.0.h),
      height: 55.53.h,
      width: 32.206.h,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 4.44.h,
          mainAxisSpacing: 4.44.h,
        ),
        itemCount: pagesList.length,
        itemBuilder: (context, index) => GestureDetector(
          child: riveWidgets()[index],
          onTap: () {
            onNavWidgetTapped(index, context, onStopClicked);
          },
        ),
      ),
    );
  }

  Widget popUpTablet(context, {Function? onStopClicked}) {
    pagesList = iconScreenMapTablet.keys.toList();
    iconStateMachines = iconScreenMapTablet.values.toList();
    return BottomNavigationBar(
      items: List.generate(
        pagesList.length,
        (index) {
          return BottomNavigationBarItem(
            backgroundColor: Colors.transparent,
            icon: riveWidgets()[index],
            label: '',
          );
        },
      ),
      onTap: (index) async {
        onNavWidgetTapped(index, context, onGlobalStopClicked);
      },
    );
  }

  void handleAction(KidsDashboardAction action) async {
    if (action == KidsDashboardAction.autoguide) {
      getClassroom();
    }
    await Future.delayed(const Duration(seconds: 1));

    switch (action) {
      case KidsDashboardAction.home:
        break;
      case KidsDashboardAction.autoguide:
        moveToLessonScreen();
        break;
      case KidsDashboardAction.courses:
        _navigateToCourses();
        break;
      case KidsDashboardAction.qr:
        Get.toNamed(Routes.qrCodeScan);
        break;
      case KidsDashboardAction.messages:
<<<<<<< HEAD
        if (kDebugMode) {
          print('TODO: go to messages');
        }
=======
>>>>>>> review
        break;
      case KidsDashboardAction.stop:
        var isParent = false;
        if (userResponse.isNotEmpty) {
          UserResponse user = userResponse[0];
          if (user.roles.isNotEmpty) {
            Roles roles = user.roles[0];
            if (userRoleNames[roles.name] == UserRole.parents) {
              isParent = true;
            }
          }
        }
        if (isParent) {
          goToStudentsScreen();
        } else {
          if (Get.context != null) {
            logout(Get.context!);
          }
        }
    }
  }

  void _navigateToCourses() {
    final user = childProfile();

    if (user == null) {
      return;
    }

    final classroomsList = classrooms.map((element) => element).toList();
    if (classroomsList.isEmpty) {
      Get.until((route) =>
          Get.currentRoute == Routes.chooseCourse ||
          Get.currentRoute == Routes.kidsDashboard);

      return;
    }

    final arguments = {
      "user": user,
      "classrooms": classrooms.map((element) => element).toList()
    };

<<<<<<< HEAD
    Get.toNamed(Routes.chooseCourse, arguments: arguments);
    if (classrooms.isNotEmpty && !isClassroomAutomated.value) {
      Get.toNamed(Routes.chooseCourse, arguments: arguments);
=======
    Get.toNamed(Routes.ChooseCourse, arguments: arguments);
    if (classrooms.isNotEmpty && !isClassroomAutomated.value) {
      Get.toNamed(Routes.ChooseCourse, arguments: arguments);
>>>>>>> review
    }
  }

  void onNavWidgetTapped(
      int index, BuildContext context, Function? onStopClicked) async {
    if (pagesList[index] == "autoguide-icon-learners") {
      getClassroom();
    }

    await Future.delayed(const Duration(seconds: 1));

    //     'home-icon-learners': Container(),
    // 'qr-icon-learners': Container(),
    // 'autoguide-icon-learners': Container(),
    // 'messages-icons-leaners': Container(),
    // 'course-icon-learners': Container(),
    // 'stop-icon-learners': Container()

    switch (pagesList[index]) {
      case 'home-icon-learners':
        // Get.toNamed(Routes.Enrollments);
        Navigator.popUntil(
          context,
          ModalRoute.withName(Routes.kidsDashboard),
        );
        break;
      case 'qr-icon-learners':
        Navigator.popUntil(
          context,
          ModalRoute.withName(Routes.kidsDashboard),
        );
        Get.toNamed(Routes.qrCodeScan);
        break;
      case 'autoguide-icon-learners':
        Navigator.popUntil(
          context,
          ModalRoute.withName(Routes.kidsDashboard),
        );
        moveToLessonScreen();
        break;
      case 'messages-icons-leaners':
        // Get.toNamed(Routes.Transactions);
        break;
      case 'course-icon-learners':
        Get.toNamed(Routes.chooseCourse,
            arguments: classrooms.map((element) => element).toList());
        if (classrooms.isNotEmpty && !isClassroomAutomated.value) {
<<<<<<< HEAD
          Get.toNamed(Routes.chooseCourse,
=======
          Get.toNamed(Routes.ChooseCourse,
>>>>>>> review
              arguments: classrooms.map((element) => element).toList());
        }
        break;
      case 'stop-icon-learners':
        if (onStopClicked != null) {
          onStopClicked();
        } else {
          Navigator.popUntil(
              context, ModalRoute.withName(Routes.kidsDashboard));
        }
        break;
      default:
        break;
    }
  }

  UserResponse? childProfile() {
    if (childResponse.isNotEmpty) {
      return childResponse[0] as UserResponse?;
    }
    if (userResponse.isNotEmpty) {
      return userResponse[0];
    }
    return null;
  }

  void kidOnBoardingCheck() async {
    isFirstTime.value = await _localStorage.getBool("lesson_first_time");
  }

  void kidOnBoardingCheckOff() {
    _localStorage.setBool("lesson_first_time", false);
    kidOnBoardingCheck();
  }

  void goToStudentsScreen() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;
    String returnToken =
        await _localStorage.secureStorageRead(key: "return_token");

    var loginService = _authRepository.getParentToken(returnToken);

    callDataService(
      loginService,
      onSuccess: _handleLoginSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        } else if (e is BaseException) {
          showMessage(e.message);
        } else if (e is UnauthorizedException) {
          deleteTokenAndLogout();
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleLoginSuccess(BaseResponse<TokenResponse> response) async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();

    if (response.data.token != null && response.data.refreshToken != null) {
      _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token!,
        "refresh_token": response.data.refreshToken!,
        "expire_at": response.data.expiresAt ?? 0
      });

      BaseResponse<UserResponse> userData = await _userRepository.getUserData();

      _localStorage.secureStorageWrite(
        key: "user_role",
        value: userData.data.roles[0].roleId.toString(),
      );

      _localStorage.secureStorageWrite(
        key: "user_email",
        value: userData.data.email,
      );

      _localStorage.secureStorageWrite(
        key: "user_id",
        value: userData.data.id.toString(),
      );
      _localDataSource.cacheUserDataResponse(userData.data);

      Get.offAllNamed(Routes.chooseZone);
    } else {
      showErrorMessage("token not valid");
    }

    return;
  }

  void _getAssignment() {
    Future<BaseResponse<GetMessagesResponse>> messagesSevice =
        _messagesRepository.getAllEvents(filterType: 'assignment');

    callDataService(
      messagesSevice,
      onSuccess: (response) {
        assignments.value =
            (response).data.data;
      },
      onError: (e) {
        userRewardsData.value = UserRewardsData(null);
        if (e is AppException) {
<<<<<<< HEAD
          if (kDebugMode) {
            print(e.message.toString());
          }
        }
        if (kDebugMode) {
          print(e.toString());
=======
>>>>>>> review
        }
      },
    );
  }

  Future<bool> _hasParentOrTeackerTocken() async {
    final resultToken =
        await _localStorage.secureStorageRead(key: 'parent_or_teacher_token');
    return resultToken.isNotEmpty;
  }

  void getStudentRawards() async {
    if (_studentClassRoomsResponse == null) {
      return;
    }

    final studentId = _studentClassRoomsResponse!.userId;
    final hasParentOrTeacherToken = await _hasParentOrTeackerTocken();

    if (!hasParentOrTeacherToken) {
      final localData = _localDataSource.getUserReward(studentId);
      userRewardsData.value = UserRewardsData(localData);
      return;
    }

    Future<BaseResponse<UserRewardsResponse>> rewardsSevice =
        _userRepository.getUserRewards();
    callDataService(
      rewardsSevice,
      onSuccess: _handleRewardsFetch,
      onError: (e) async {
        final localData = _localDataSource.getUserReward(studentId);
        userRewardsData.value = UserRewardsData(localData);

        if (e is AppException) {
<<<<<<< HEAD
          if (kDebugMode) {
            print(e.message.toString());
          }
        }
        if (kDebugMode) {
          print(e.toString());
=======
>>>>>>> review
        }
      },
    );
  }

  void getClassroom() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    Future<BaseResponse<StudentClassRoomsResponse>> classroomService =
        _studentClassroomRepository.getClassrooms();
    callDataService(
      classroomService,
      onSuccess: _handleClassroomFetch,
      onError: (e) {
        if (e is AppException) {
<<<<<<< HEAD
          if (kDebugMode) {
            print(e.message.toString());
          }
        }

=======
        }
>>>>>>> review
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleClassroomFetch(
      BaseResponse<StudentClassRoomsResponse> response) async {
    bool isFirstRequest = _studentClassRoomsResponse == null;
    _studentClassRoomsResponse = response.data;
    getStudentRawards();

    List<Classrooms> newClassrooms = [];

    // ignore: avoid_function_literals_in_foreach_calls
    response.data.classrooms.forEach((element) async {
      element.setCourseTemplate(
        await _studentClassroomRepository.getClassroomTemplateFromCache(
            url: element.courseTemplateUrl),
      );

      newClassrooms.add(element);

      if (newClassrooms.length == response.data.classrooms.length) {
        classrooms.value = newClassrooms;
        isClassroomAutomated.value =
            (_studentClassRoomsResponse!.isAutomated == true ||
                _studentClassRoomsResponse!.isAutomated == 1);

        if (isFirstRequest && isClassroomAutomated.value) {
          final classroomResult = response.data.classrooms.firstWhereOrNull(
              (element) => element.classroomId == response.data.classroomId);
          if (classroomResult != null &&
              classroomResult.courseStatus.currentLesson > 0) {
            _moveToLessonScreen(classroomResult.classroomId,
                classroomResult.courseStatus.currentLesson);
          } else {
            moveToLessonScreen();
          }
        }
      }
    });
  }

  Future<void> _handleRewardsFetch(
      BaseResponse<UserRewardsResponse> response) async {
    if (_studentClassRoomsResponse == null) {
      return;
    }

    final userId = _studentClassRoomsResponse!.userId;

    final userRewards = response.data.items
        .firstWhereOrNull((element) => element.studentId == userId);

    userRewardsData.value = UserRewardsData(userRewards);
  }

  void _popToRoot() {
    Get.until((route) => Get.currentRoute == Routes.kidsDashboard);
  }

  void handleLessonFinished(int classroomId, int nextLessonId) {
    getClassroom();

    int? classroomIdResult;
    int? lessonIdResult;

    bool successNavigation = false;
    if (nextLessonId <= 0) {
      if (_studentClassRoomsResponse?.classrooms != null) {
        final responseClassrooms = _studentClassRoomsResponse!.classrooms;
        final currentIndex = responseClassrooms
            .indexWhere((element) => element.classroomId == classroomId);
        Classrooms? classroomResult;
        for (int i = currentIndex; i < responseClassrooms.length; i++) {
          if (responseClassrooms[i].courseStatus.currentLesson > 0) {
            classroomResult = responseClassrooms[i];
            break;
          }
        }
        classroomIdResult = classroomResult?.classroomId;
        lessonIdResult = classroomResult?.courseStatus.currentLesson;
      }
    } else {
      classroomIdResult = classroomId;
      lessonIdResult = nextLessonId;
    }

    if (classroomIdResult != null && lessonIdResult != null) {
      successNavigation =
          _moveToLessonScreen(classroomIdResult, lessonIdResult);
    }

    if (!successNavigation) {
      _popToRoot();
    }
  }

  moveToLessonScreen() {
    if (classrooms.isEmpty || _studentClassRoomsResponse == null) {
      _popToRoot();
      return;
    }

    final responseAllClassrooms = _studentClassRoomsResponse!.classrooms;
    int classroomIdResult = (responseAllClassrooms.firstWhereOrNull(
                (element) => element.courseStatus.currentLesson > 0) ??
            responseAllClassrooms.first)
        .classroomId;

    final classroomResult = classrooms.firstWhereOrNull(
        (element) => element.classroomId == classroomIdResult);

    bool successNavigation = false;
    if (classroomResult != null) {
      if (classroomResult.courseStatus.currentLesson == 0) {
        showErrorMessage('We have completed lessons for the day.');
      } else {
        successNavigation = _moveToLessonScreen(
            classroomIdResult, classroomResult.courseStatus.currentLesson);
      }
    }

    if (!successNavigation) {
      _popToRoot();
    }
  }

  bool _moveToLessonScreen(int classroomId, int lessonId) {
    if (classrooms.isEmpty || _studentClassRoomsResponse == null) {
      return false;
    }

    final classroomResult = classrooms
        .firstWhereOrNull((element) => element.classroomId == classroomId);
    if (classroomResult == null) {
      return false;
    }

    final unitsResult = classroomResult
        .getCourseTemplate()
        .courseUnits
        .where((element) => element.lessons
            .where((lesson) {
              return lessonId.toString() == lesson.lessonId;
            })
            .toList()
            .isNotEmpty);
    if (unitsResult.isEmpty) {
      return false;
    }

    Unit currentUnit = unitsResult.first;
    final lessonsResult = currentUnit.lessons
        .where((lesson) => lesson.lessonId == lessonId.toString());
    if (lessonsResult.isEmpty) {
      return false;
    }

    Lesson lesson = lessonsResult.first;
    if (lesson.presentation != null) {
      Get.offNamedUntil(Routes.movie, ModalRoute.withName(Routes.kidsDashboard),
          arguments: {
            "presentation": lesson.presentation,
            "classroom": classroomResult,
            "lesson": lesson,
            "unit": currentUnit,
          });
    } else {
      Get.offNamedUntil(
          Routes.question, ModalRoute.withName(Routes.kidsDashboard),
          arguments: {
            "lesson": lesson,
            "unit": currentUnit,
            "classroom": classroomResult
          });
    }
    return true;
  }

  goToStudentScreen() {
    _localStorage.getString("returnToken");
  }

  void selectCourse(course) {
    selectedClassroom = course;
  }
}
