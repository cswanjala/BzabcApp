import 'package:bzabcflutter/app/core/base/base_login_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';

import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';

class RegisterTransitionsController extends BaseLoginController {
  var isActiveIndex = 0.obs;
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final StudentsRepository _studentsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());

  Map<int, String> getStepText() => {
        1: AppStrings.registerParent.tr,
        2: AppStrings.registerLearner.tr,
        3: AppStrings.chooseCourse.tr,
        4: AppStrings.startLearning.tr
      };
  Map<int, String> getStepImage() => {
        1: 'parents.svg',
        2: 'children.svg',
        3: 'online-education.svg',
        4: 'think-out-of-the-box.svg'
      };

  Map<int, String> getStepLink() => {
        1: Routes.registerParent,
        2: Routes.registerChild,
        3: Routes.registerChooseCourse,
        4: Routes.parentDashboard // updated and not used
      };

  @override
  void onInit() {
    _localStorage.secureStorageWrite(key: 'zoneState', value: "3");
    super.onInit();
  }

   @override
  void onHidden() {
  }

  @override
  void onReady() {
    super.onReady();
    isActiveIndex.value = (Get.arguments ?? 1) - 1;

    Future.delayed(const Duration(milliseconds: 300)).then((value) {
      isActiveIndex.value = Get.arguments ?? 1;
    });

    Future.delayed(
      const Duration(milliseconds: 2300),
      // ignore: unrelated_type_equality_checks
      () => (isActiveIndex == 4)
          ? _autoLoginStudent()
          : Get.offNamed(
              // ignore: collection_methods_unrelated_type
              getStepLink()[isActiveIndex]!,
            ),
    );
  }

  Future<void> _autoLoginStudent() async {
    // set the initial state to first timer
    _localStorage.setBool("lesson_first_time", true);

    //change Zone state
    _localStorage.secureStorageWrite(key: 'zoneState', value: "1");

    var studentService = _studentsRepository.getStudentsList();

    callDataService(
      studentService,
      onSuccess: _handleStudentAutoLogin,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    return;
    // mark as first time to show dialog
  }

  void _handleStudentAutoLogin(
      BaseResponse<StudentListResponse> response) async {
    var student = response.data.data[0];

    studentLogin(username: student.username);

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

  void _handleLoginSuccess(BaseResponse<TokenResponse> response) async {
    // await _localStorage.secureStorageDeleteAll();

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

  @override
  void onClose() {
    isActiveIndex.close();
    super.onClose();
  }
}
