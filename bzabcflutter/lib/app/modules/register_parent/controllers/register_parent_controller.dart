import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/api_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:super_tooltip/super_tooltip.dart';

class RegisterParentController extends BaseController {
  final GlobalKey<FormState> registerParentFormKey = GlobalKey<FormState>();

  late TextEditingController emailController, passwordController;

  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  late FocusNode emailFocusNode, passwordFocusNode;
  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  Rx<bool> canPushNext = true.obs;

  var email = '';
  var password = '';

  var emailValidator = false.obs;
  var passwordValidator = false.obs;

  var emailErrorText = ''.obs;
  var passwordErrorText = ''.obs;

  SuperTooltip? tooltipEmail;
  SuperTooltip? tooltipPwd;
  Key? iconKey;

  String? validateEmail(String value) {
    if (!GetUtils.isEmail(value)) {
      return "Provide valid Email";
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value.length < 6) {
      return "Password must be of 6 characters";
    }
    return null;
  }

  signUpCheckDetails() {
    emailErrorText.value = "";
    passwordErrorText.value = "";
    canPushNext.value = false;

    String error1 = 'Please enter your email and password';
    String error2 = 'Email is required';
    String error3 = 'Password is required';

    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      if (emailController.text.trim().isEmpty) {
        showErrorMessage(error2);

        emailErrorText.value = error2;
        return;
      } else if (passwordController.text.trim().isEmpty) {
        passwordErrorText.value = error3;

        showErrorMessage(error3);
        return;
      }
      canPushNext.value = true;

      emailErrorText.value = error2;
      passwordErrorText.value = error3;
      showErrorMessage(error1);
      return;
    } else if (validateEmail(emailController.text.trim()) != null) {
      String error4 = validateEmail(emailController.text.trim())!;
      emailErrorText.value = error4;
      canPushNext.value = true;
      showErrorMessage(error4);

      return;
    } else if (validatePassword(passwordController.text.trim()) != null) {
      String error5 = validateEmail(passwordController.text.trim())!;
      passwordErrorText.value = error5;
      canPushNext.value = true;

      showErrorMessage(error5);
      return;
    } else {
      checkValidation();
    }
  }

  void checkValidation() async {
    _localStorage.secureStorageDeleteAuthDataExeptRememberMe();
    if (!pagingController.canLoadNextPage()) return;
    pagingController.isLoadingPage = true;
    canPushNext.value = false;

    emailValidator.value = false;
    passwordValidator.value = false;

    emailErrorText.value = "";
    passwordErrorText.value = "";

    var signupData = _userRepository.signupParentValidate(
      emailController.text,
      passwordController.text,
    );



    callDataService(
      signupData,
      onSuccess: (value) {
        // Get.toNamed(Routes.RegisterChild);
        Get.toNamed(Routes.registerTransactions, arguments: 2);
      },
      onError: (e) {
        canPushNext.value = true;
        String? errorMessage;
        if (e is ApiException) {
          if (e.errors != null) {
            if (e.errors!.keys.toList().contains('email')) {
              emailErrorText.value = e.errors!['email']![0];
              emailValidator.value = true;
              errorMessage = emailErrorText.value;
            }
            if (e.errors!.keys.toList().contains('password')) {
              passwordErrorText.value = e.errors!['password']![0];
              passwordValidator.value = true;
              errorMessage = passwordErrorText.value;
            }
          }
        }
        showMessage(errorMessage ?? 'An error occured: unknown.');
      },
    );

    pagingController.isLoadingPage = false;
  }

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    emailFocusNode = FocusNode();
    passwordFocusNode = FocusNode();
  }

  @override
  void onReady() {
    super.onReady();
    canPushNext.value = true;
  }

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    passwordErrorText.close();
    emailErrorText.close();
    passwordValidator.close();
    emailValidator.close();
    canPushNext.close();
  }

  final pagingController = PagingController();
}
