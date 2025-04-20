import 'package:bzabcflutter/app/constants/key_constants.dart';
import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/model/user_role.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/flavors/app_properties.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:devicelocale/devicelocale.dart';
import 'package:nb_utils/nb_utils.dart';

class BaseLoginController extends BaseController {
  final ApplicationProperties _applicationProperties =
  Get.find(tag: (ApplicationProperties).toString());
  final AuthRepository _authRepository =
  Get.find(tag: (AuthRepository).toString());
  final UserRepository _userRepository =
  Get.find(tag: (UserRepository).toString());
  final PreferenceManager _localStorage =
  Get.find(tag: (PreferenceManager).toString());
  final LocalDataSource _localDataSource =
  Get.find(tag: (LocalDataSource).toString());

  final pagingController = PagingController<BaseResponse<TokenResponse>>();

  void goToStudentsScreen() async {
    if (!pagingController.canLoadNextPage()) return;

    try {
      pagingController.isLoadingPage = true;
      final returnToken = await _localStorage.secureStorageRead(key: "return_token");
      final loginService = _authRepository.getParentToken(returnToken);

      callDataService(
        loginService,
        onSuccess: handleParentLoginSuccess,
        onError: (e) {
          showMessage(e is BaseException ? e.message : AppStrings.defaultError.tr);
          deleteTokenAndLogout();
          _applicationProperties.reportError(e);
        },
      );
    } finally {
      pagingController.isLoadingPage = false;
    }
  }

  Future<void> handleParentLoginSuccess(BaseResponse<TokenResponse> response) async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();

    if (response.data.token != null && response.data.refreshToken != null) {
      _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token!,
        "refresh_token": response.data.refreshToken!,
        "expire_at": response.data.expiresAt ?? 0,
        "logged_in": true
      });

      final userData = await _userRepository.getUserData();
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
      showErrorMessage("Token not valid");
    }
  }

  void login({
    required String email,
    required String password,
    bool? remember,
    required Function(Object) onError,
  }) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    try {
      final loginService = _authRepository.authenticate(email, password);

      callDataService(
        loginService,
        onSuccess: (response) => _handleLoginSuccess(response, remember ?? false ? email : null),
        onError: (e) {
          pagingController.isLoadingPage = false;
          onError(e);
        },
      );
    } finally {
      pagingController.isLoadingPage = false;
    }
  }

  void resetPassword({
    required String email,
    required Function(Object) onError,
  }) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    try {
      var preferredLanguage = '';

      final languages = await Devicelocale.preferredLanguages;
      if (languages != null && languages.isNotEmpty && languages[0] is String) {
        var components = (languages[0] as String).split('-');
        if (components.isNotEmpty) {
          preferredLanguage = components[0];
        }
      }

      final loginService = _authRepository.resetPassword(email, preferredLanguage);

      callDataService(
        loginService,
        onSuccess: (response) {
          pagingController.isLoadingPage = false;
          Get.toNamed(Routes.ResetPasswordSuccess);
        },
        onError: (e) {
          pagingController.isLoadingPage = false;
          onError(e);
        },
      );
    } finally {
      pagingController.isLoadingPage = false;
    }
<<<<<<< HEAD

    var loginService = _authRepository.resetPassword(email, preferredLanguage);

    callDataService(
      loginService,
      onSuccess: (BaseResponse<void> response) {
        pagingController.isLoadingPage = false;
        Get.toNamed(Routes.resetPasswordSuccess);
      },
      onError: (e) {
        pagingController.isLoadingPage = false;
        onError(e);
      },
    );
=======
>>>>>>> review
  }

  Future<void> _handleLoginSuccess(BaseResponse<TokenResponse> response, String? rememberUserNameOrEmail) async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();

    if (response.data.token != null && response.data.refreshToken != null) {
      _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token!,
        "refresh_token": response.data.refreshToken!,
        "expire_at": response.data.expiresAt ?? 0,
        "logged_in": true
      });

      if (rememberUserNameOrEmail != null) {
        _localStorage.secureStorageWrite(
<<<<<<< HEAD
            key: userRememberUsernameOrEmail,
            value: rememberUserNameOrEmail);
      }

      BaseResponse<UserResponse> userData;
      try {
        userData = await _userRepository.getUserData();
        pagingController.isLoadingPage = false;
      } catch (e) {
        _localStorage
            .secureStorageDeleteAuthDataExeptRememberMe()
            .then((value) {
          _localDataSource.deleteUserResponses().then((value) {
            showErrorMessage(AppStrings.badRequestError.tr);
          });
        });
        pagingController.isLoadingPage = false;
        rethrow;
=======
          key: USER_REMEMBER_USERNAME_OR_EMAIL,
          value: rememberUserNameOrEmail,
        );
>>>>>>> review
      }

      final userData = await _userRepository.getUserData();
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

<<<<<<< HEAD
      if (userRoleIds[userData.data.roles[0].roleId] == UserRole.parents) {
        Get.offAllNamed(Routes.parentDashboard);
      } else if (userRoleIds[userData.data.roles[0].roleId] ==
          UserRole.teacher) {
        isParent.value = false;
        Get.offAllNamed(Routes.teacherDashboard);
      } else if (userRoleIds[userData.data.roles[0].roleId] ==
          UserRole.students) {
        pagingController.isLoadingPage = true;
        final hasParent = await _userRepository.getStudentHasParent();
        pagingController.isLoadingPage = false;

        if (hasParent) {
          Get.offAllNamed(Routes.kidsDashboard);
        } else {
          Get.offAllNamed(Routes.adultLoginAccountNav);
        }
      } else {
        if (userData.data.email == null || userData.data.email == "") {
          Get.offAllNamed(Routes.adultLoginAccountNav);
        } else {
          Get.offAllNamed(Routes.kidsDashboard);
        }
=======
      final userRole = userRoleIds[userData.data.roles[0].roleId];
      switch (userRole) {
        case UserRole.PARENTS:
          Get.offAllNamed(Routes.ParentDashboard);
          break;
        case UserRole.TEACHER:
          isParent.value = false;
          Get.offAllNamed(Routes.TeacherDashboard);
          break;
        case UserRole.STUDENT:
          pagingController.isLoadingPage = true;
          final hasParent = await _userRepository.getStudentHasParent();
          pagingController.isLoadingPage = false;
          Get.offAllNamed(hasParent ? Routes.KidsDashboard : Routes.AdultLoginAccountNav);
          break;
        default:
          Get.offAllNamed(userData.data.email == null || userData.data.email == "" ? Routes.AdultLoginAccountNav : Routes.KidsDashboard);
          break;
>>>>>>> review
      }
    } else {
      showErrorMessage("Token not valid");
    }

<<<<<<< HEAD
    setValue(userLoggedIn, true);
    setValue(token, response.data.token);

    return;
=======
    setValue(USER_LOGGED_IN, true);
    setValue(TOKEN, response.data.token);
>>>>>>> review
  }

  @override
  void onHidden() {
    // TODO: implement onHidden
  }
}
