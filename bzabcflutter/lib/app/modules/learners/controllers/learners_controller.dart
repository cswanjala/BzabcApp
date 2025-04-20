// ignore_for_file: unused_import

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/utils/rewards_ui_states.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_reports_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';

enum StudentUIState {
  studentLoading,
  studentError,
  studentReady,
}

class LearnersController extends BaseController {
  final StudentsRepository _studentsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final SubscriptionRepository _subscriptionRepository =
      Get.find(tag: (SubscriptionRepository).toString());

  final pagingController = PagingController();
  bool autoChangeOn = false;

  RxList<StudentFromParentResponse> allStudents =
      <StudentFromParentResponse>[].obs;
  var allStudentsPlain = [].obs;
  var userRewards = <UserReward>[];

  Rx<StudentUIState> studentUIState = StudentUIState.studentLoading.obs;

  Rx<RewardsUIState> rewardsUIState = RewardsUIState.rewardsLoading.obs;

  @override
  void onInit() {
    super.onInit();
    showBaseWidgets.value = true;
    isProfileEditable.value = true;

    getStudents();
    getStudentsFromParents();
  }

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    allStudentsPlain.close();
    isProfileEditable.close();
    studentUIState.close();
    rewardsUIState.close();
    allStudents.close();
    super.onClose();
  }

  void onDataChangeAction() {
    getStudents();
  }

  void getStudents() {
    if (!pagingController.canLoadNextPage()) return;
    pagingController.isLoadingPage = true;
    var studentService = _studentsRepository.getStudentsList();

    callDataService(
      studentService,
      onSuccess: _handleStudentsFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    _loadUserRewards();
    pagingController.isLoadingPage = false;
  }

  void getStudentsFromParents() {
    if (!pagingController.canLoadNextPage()) return;
    studentUIState.value = StudentUIState.studentLoading;

    pagingController.isLoadingPage = true;

    var studentFromParentService =
        _studentsRepository.getStudentsFromParentsList();

    callDataService(
      studentFromParentService,
      onSuccess: _handleStudentsParentFetch,
      onError: (e) {
        studentUIState.value = StudentUIState.studentError;
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    // _loadUserRewards();
    pagingController.isLoadingPage = false;
  }

  void setAutoGuide(bool value, int childId) {
    for (var e in allStudents) {
      if (e.student.id == childId) {
        e.autoguide = value;
      }
    }
    allStudents.refresh();
  }

  void changeAutoGuide(bool value, {int? index}) {
    if (autoChangeOn) return;

    autoChangeOn = true;
    var autoGuideService = _subscriptionRepository.autoGuideEnrollmentUpdate(
      allStudents[index!].student.id,
      value,
    );

    allStudents[index].setAutoGuide = value;
    allStudents.refresh();

    callDataService(
      autoGuideService,
      onSuccess: (newvalue) {
        autoChangeOn = false;
      },
      onError: (e) {
        autoChangeOn = false;
        allStudents[index].setAutoGuide = !value;
        allStudents.refresh();
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
  }

  void _loadUserRewards() {
    rewardsUIState.value = RewardsUIState.rewardsLoading;
    final service = _userRepository.getUserRewards();

    callDataService(
      service,
      onSuccess: _handleUserRewardsFetch,
      onError: (e) {
        rewardsUIState.value = RewardsUIState.rewardsError;

        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
  }

  void _handleUserRewardsFetch(
      BaseResponse<UserRewardsResponse> response) async {
    userRewards = response.data.items;
    rewardsUIState.value = RewardsUIState.rewardsReady;
  }

  var myCoursesData = [].obs;

  void _handleStudentsFetch(BaseResponse<StudentListResponse> response) async {
    allStudentsPlain.value = response.data.data;
    // studentUIState.value = StudentUIState.studentReady;

    //showToast('${allStudents.length} ${myCoursesData.length}');
    // getAllStudentsPerformance();
  }

  void _handleStudentsParentFetch(
      BaseResponse<StudentFromParentListResponse> response) async {
    allStudents.value = response.data.data;
    studentUIState.value = StudentUIState.studentReady;
  }

  void getAllStudentsPerformance() {
    for (int i = 0; i < allStudents.length; i++) {
      var studentReport =
          _studentsRepository.getStudentReportsById(allStudents[i].id);
      callDataService(
        studentReport,
        onSuccess: _handleCoursesFetch,
        onError: (e) {
          if (e is AppException) {
            showErrorMessage(e.message);
            rewardsUIState.value = RewardsUIState.rewardsError;
          }
        },
      );
    }
  }

  void _handleCoursesFetch(
      BaseResponse<StudentReportsDataResponse> response) async {
    for (var element in response.data.data) {
      myCoursesData.add(element);
    }
    rewardsUIState.value = RewardsUIState.rewardsReady;
    // showToast('${allStudents.length} ${myCoursesData.length}');
    return;
  }

  void getCourses(int studentId) {
    var studentService = _studentsRepository.getStudentReportsById(studentId);

    rewardsUIState.value = RewardsUIState.rewardsLoading;
    callDataService(
      studentService,
      onSuccess: _handleCoursesFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
          rewardsUIState.value = RewardsUIState.rewardsError;
        }
      },
    );
  }

  void _handleLoginSuccess(BaseResponse<TokenResponse> response) async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();

    if (response.data.token != null && response.data.refreshToken != null) {
      _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token!,
        "refresh_token": response.data.refreshToken!,
        "expire_at": response.data.expiresAt ?? 0,
      });


      Get.offAllNamed(Routes.kidsDashboard);

      // if (userData.data.roles[0].userRole == UserRole.PARENTS) {
      //   if (userData.data.email == null || userData.data.email == "") {
      //     Get.offAllNamed(Routes.AdultLoginAccountNav);
      //   }
      //   Get.offAllNamed(Routes.ChooseZone);
      // } else {
      //   if (userData.data.email == null || userData.data.email == "") {
      //     Get.offAllNamed(Routes.AdultLoginAccountNav);
      //   }

      //   Get.offAllNamed(Routes.KidsDashboard);
      // }
    } else {
      showErrorMessage("token not valid");
    }

    return;
  }

  void studentLogin({required String username}) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var loginService = _authRepository.studentLogin(username);

    callDataService(
      loginService,
      onSuccess: _handleLoginSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
          if (e.errors != null && e.errors!.isNotEmpty) {
            if (e.errors!.keys.toList().contains('email')) {
              // emailErrorText.value = e.errors!['email']![0];
              // emailValidator.value = true;
            }
          }
        } else if (e is BaseException) {
          showMessage(e.message);
        }
      },
      // onComplete: () {
      //   pagingController.isLoadingPage = false;
      // },
    );
    pagingController.isLoadingPage = false;
  }
}
