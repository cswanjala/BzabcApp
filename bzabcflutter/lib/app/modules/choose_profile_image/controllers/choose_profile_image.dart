import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';

class WhoIsLearningController extends BaseController {
  final StudentsRepository _studentsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());

  final pagingController = PagingController();

  var allStudents = [].obs;

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();
    // zoneState = 1;
    _localStorage.secureStorageWrite(key: 'zoneState', value: "1");
    getStudents();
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
        key: "student_user_id",
        value: userData.data.id.toString(),
      );

      _localDataSource.cacheUserDataResponse(userData.data);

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
}
