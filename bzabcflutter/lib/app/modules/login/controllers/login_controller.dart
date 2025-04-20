import 'package:bzabcflutter/app/constants/key_constants.dart';
import 'package:bzabcflutter/app/core/base/base_login_controller.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends BaseLoginController {
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  late TextEditingController emailController, passwordController;

  late FocusNode emailFocusNode, passwordFocusNode;

  var emailErrorText = ''.obs;
  var passwordErrorText = ''.obs;
  var rememberMe = false.obs;
  var _loginAttemptsCount = 0;
  Rx<bool> canSignInPush = true.obs;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController(text: '');
    passwordController = TextEditingController(text: '');
    emailFocusNode = FocusNode();
    passwordFocusNode = FocusNode();
    fetchStoredData();
  }

  onChecked() {
    if (rememberMe.value == true) {
      rememberMe.value = false;
    } else {
      rememberMe.value = true;
    }
  }

  @override
  void onReady() {
    super.onReady();
    canSignInPush.value = true;
  }

  @override
  void onClose() {
    emailErrorText.close();
    passwordErrorText.close();
    rememberMe.close();
    canSignInPush.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }

  Future<void> fetchStoredData() async {
    final rememberUsernameOrEmail = await _localStorage.secureStorageRead(
        key: userRememberUsernameOrEmail);

    rememberMe.value = true;
    emailController.text = rememberUsernameOrEmail;
    }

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

  void checkLogin() {
    final isValid = loginFormKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    loginFormKey.currentState!.save();
  }

  void checkResetDetails() {
    if (emailController.text.trim().isEmpty) {
      String error = 'Email is required';
      showErrorMessage(error);
      emailErrorText.value = error;
      return;
    }

    emailErrorText.value = '';

    resetPassword(
      email: emailController.text,
      onError: (e) {
        if (e is BaseApiException && e.errors != null && e.errors!.isNotEmpty) {
          emailErrorText.value = '';
          passwordErrorText.value = '';

          if (e.errors!.keys.toList().contains('username')) {
            emailErrorText.value = e.errors!['username']![0];
            showErrorMessage(emailErrorText.value);
          }
        } else if (e is BaseException) {
          passwordErrorText.value = e.message;
          emailErrorText.value = e.message;
          showErrorMessage(e.message);
        }
      },
    );
  }

  void checkLoginDetails() {
    canSignInPush.value = false;

    emailErrorText.value = "";
    passwordErrorText.value = "";

    String error1 = 'Please enter your email and password';
    String error2 = 'Email is required';
    String error3 = 'Password is required';

    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      if (emailController.text.trim().isEmpty) {
        showErrorMessage(error2);

        emailErrorText.value = error2;
        canSignInPush.value = true;

        return;
      } else if (passwordController.text.trim().isEmpty) {
        passwordErrorText.value = error3;
        showErrorMessage(error3);
        canSignInPush.value = true;

        return;
      }
      emailErrorText.value = error2;
      passwordErrorText.value = error3;
      showErrorMessage(error1);
      canSignInPush.value = true;

      return;
    } else if (validatePassword(passwordController.text.trim()) != null) {
      String error5 = validateEmail(passwordController.text.trim())!;
      passwordErrorText.value = error5;
      showErrorMessage(error5);
      canSignInPush.value = true;

      return;
    } else {
      login(
        email: emailController.text,
        password: passwordController.text,
        remember: rememberMe.value,
        onError: (e) {
          if (e is BaseApiException &&
              e.errors != null &&
              e.errors!.isNotEmpty) {
            emailErrorText.value = '';
            passwordErrorText.value = '';

            String resultMessage = '';
            final keys = e.errors!.keys.toList();

            if (keys.contains('email')) {
              emailErrorText.value = e.errors!['email']![0];
              resultMessage = emailErrorText.value;
            } else if (keys.contains("username")) {
              emailErrorText.value = e.errors!['username']![0];
              resultMessage = emailErrorText.value;
            } else if (keys.contains('password')) {
              passwordErrorText.value = e.errors!['password']![0];
              resultMessage = passwordErrorText.value;
            } else if (keys.contains('notActive')) {
              Get.toNamed(Routes.verifyMe, arguments: {
                'login': emailController.text,
                'password': passwordController.text
              });
            }

            if (resultMessage.isNotEmpty) {
              showErrorMessage(resultMessage);
            }
          } else if (e is BaseException) {
            passwordErrorText.value = e.message;
            emailErrorText.value = e.message;
            showErrorMessage(e.message);
          }

          _loginAttemptsCount++;
          if (_loginAttemptsCount >= 3 && Get.context != null) {
            Navigator.popUntil(
                Get.context!, ModalRoute.withName(Routes.landing));
          }
          canSignInPush.value = true;
        },
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    canSignInPush.close();
    super.dispose();
  }
}
