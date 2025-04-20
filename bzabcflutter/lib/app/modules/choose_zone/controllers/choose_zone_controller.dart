import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/model/user_role.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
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

enum ChooseZoneUIStates {
  chooseLoading,
  chooseReady,
  chooseError,
}

class ChooseZoneController extends BaseController {
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final StudentsRepository _studentsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final SubscriptionRepository _subscriptionRepository =
      Get.find(tag: (SubscriptionRepository).toString());

  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());

  final pagingController = PagingController();

  Rx<ChooseZoneUIStates> chooseZoneUIState =
      ChooseZoneUIStates.chooseLoading.obs;

  var allStudents = <StudentResponse>[].obs;
  List<SubscriptionEnrollmentResponse> enrollments = [];
  bool enrollmentsLoaded = false;
  bool enrollmentsLoadFailed = false;
  bool get _isParentRole => isUserRole(UserRole.parents);

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    zoneState = 1;
    _localStorage.secureStorageWrite(key: 'zoneState', value: "$zoneState");
    isProfileEditable.value = false;
    getStudents();

    super.onInit();
  }

  @override
  void onClose() {
    allStudents.close();
    super.onClose();
  }

  void getStudents() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var studentService = _studentsRepository.getStudentsList();

    callDataService(
      studentService,
      onSuccess: _handleStudentsFetch,
      onError: (e) {
        chooseZoneUIState.value = ChooseZoneUIStates.chooseError;
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleStudentsFetch(BaseResponse<StudentListResponse> response) async {
    for (var element in response.data.data) {
      allStudents.add(element);
    }
    chooseZoneUIState.value = ChooseZoneUIStates.chooseReady;

    if (_isParentRole) {
      getEnrollments();
    }
  }

  getEnrollments() {
    var enrollmentsService =
        _subscriptionRepository.getUsersEnrollmentsSubscriptionsList();

    callDataService(
      enrollmentsService,
      onSuccess: _handleEnrollmentsFetch,
      onError: (e) {
        enrollmentsLoadFailed = true;
      },
    );
  }

  void _handleEnrollmentsFetch(
      BaseResponse<SubscriptionEnrollmentsResponse> response) {
    enrollments = response.data.data;
    enrollmentsLoaded = true;
  }

  bool _studentHasCourses(String username) {
    bool result = false;
    for (SubscriptionEnrollmentResponse subscription in enrollments) {
      for (Assigned assignedItem in subscription.assigned) {
        if (assignedItem.username == username &&
            assignedItem.enrollments.isNotEmpty) {
          return true;
        }
      }
    }
    return result;
  }

  void studentLogin({required String username}) async {
    if (_isParentRole) {
      if (enrollmentsLoadFailed) {
        enrollmentsLoadFailed = false;
        getEnrollments();
        return;
      }

      if (!enrollmentsLoaded) {
        return;
      }

      if (_studentHasCourses(username) == false) {
        showErrorMessage(
            "You need a course to use BZabc!  Ask an adult to help you be enrolled");
        return;
      }
    }

    pagingController.isLoadingPage = true;
    _localStorage.secureStorageRead(key: 'token').then((value) {
      _localStorage.secureStorageWrite(
        key: "parent_or_teacher_token",
        value: value,
      );
    });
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
    );

    pagingController.isLoadingPage = false;
  }

  void _handleLoginSuccess(BaseResponse<TokenResponse> response) async {
    if (response.data.token != null && response.data.refreshToken != null) {
      _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token!,
        "refresh_token": response.data.refreshToken!,
        "expire_at": response.data.expiresAt ?? 0,
        "return_token": response.data.returnToken
      });

      BaseResponse<UserResponse> userData = await _userRepository.getUserData();

      _localStorage.secureStorageWrite(
        key: "student_user_id",
        value: userData.data.id.toString(),
      );
      _localDataSource.cacheUserDataResponse(userData.data);

      _localStorage.secureStorageWrite(
        key: "user_role",
        value: userData.data.roles[0].roleId.toString(),
      );

      _localStorage.secureStorageWrite(
        key: "user_email",
        value: userData.data.email,
      );

      Get.offAllNamed(Routes.kidsDashboard);
    } else {
      showErrorMessage("token not valid");
    }

    return;
  }
}
