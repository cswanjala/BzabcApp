import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:super_tooltip/super_tooltip.dart';

class LoginAdultAccountController extends BaseController {
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  late TextEditingController emailController;

  late FocusNode emailFocusNode, passwordFocusNode;

  var email = '';

  var emailValidator = false.obs;

  var emailErrorText = ''.obs;
  var signUpIsDone = false.obs;

  SuperTooltip? tooltipEmail;
  SuperTooltip? tooltipPwd;
  Key? iconKey;

  final pagingController = PagingController();

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    emailFocusNode = FocusNode();
    passwordFocusNode = FocusNode();
  }

   @override
  void onHidden() {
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

  signUpCheckDetails() {
    emailErrorText.value = "";

    String error1 = 'Please enter your email and password';
    String error2 = 'Email is required';

    if (emailController.text.trim().isEmpty) {
      if (emailController.text.trim().isEmpty) {
        showErrorMessage(error2);

        emailErrorText.value = error2;
        return;
      }
      emailErrorText.value = error2;
      showErrorMessage(error1);
      return;
    } else if (validateEmail(emailController.text.trim()) != null) {
      String error4 = validateEmail(emailController.text.trim())!;
      emailErrorText.value = error4;
      showErrorMessage(error4);
      return;
    } else {
      checkValidation();
    }
  }

  void checkValidation() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;
    emailValidator.value = false;

    emailErrorText.value = "";

    var signupData = _userRepository.addParentByStudent(
      emailController.text,
      null,
    );

    callDataService(
      signupData,
      onSuccess: (value) {
        signUpIsDone.value = true;
      },
      onError: (e) {
        Get.offAllNamed(Routes.kidsDashboard);
        if (e is BaseApiException) {
          showMessage(e.message);

          if (e.errors != null) {
            if (e.errors!.keys.toList().contains('email')) {
              emailErrorText.value = e.errors!['email']![0];
              emailValidator.value = true;
            }
          }
        }

<<<<<<< HEAD
        if (kDebugMode) {
          print(e.toString());
        }
=======
>>>>>>> review
      },
    );

    pagingController.isLoadingPage = false;
  }


  @override
  void onClose() {
    emailValidator.close();
    emailErrorText.close();
    super.onClose();
  }

  @override
  void dispose() {
    emailController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }
}
