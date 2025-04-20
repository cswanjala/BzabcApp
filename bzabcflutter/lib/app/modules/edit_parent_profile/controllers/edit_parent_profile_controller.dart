import 'dart:convert';

import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/core/alertDialog.dart';
import 'package:bzabcflutter/app/core/widget/loading.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/reports/delete_parent_response.dart';
import 'package:bzabcflutter/app/data/repository/myprofile_repository/myprofile_repository.dart';
import 'package:bzabcflutter/app/modules/image_upload/controllers/image_upload_controller.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';

class EditParentProfileController extends ImageUploadController {
  final MyProfileRepository _myProfileRepository =
      Get.find(tag: (MyProfileRepository).toString());
  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());
  final pagingController = PagingController<BaseResponse<UserResponse>>();

  late TextEditingController firstNameController,
      middleNameController,
      lastNameController,
      emailController,
      passwordController,
      phoneController;

  late FocusNode firstNameFocusNode,
      lastNameFocusNode,
      emailFocusNode,
      passwordFocusNode,
      phoneFocusNode;

  final initialProfile = Get.arguments as UserResponse;

  var firstNameValidator = false.obs;
  var lastNameValidator = false.obs;
  var passwordValidator = false.obs;
  var emailValidator = false.obs;

  var parentImage = ''.obs;
  var firstNameErrorText = ''.obs;
  var lastNameErrorText = ''.obs;
  var passwordErrorText = ''.obs;
  var conformDeletePassword = '';
  var emailErrorText = ''.obs;
  var isDeleteRequestLoading = false;

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();

    emailController = TextEditingController();
    passwordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    phoneController = TextEditingController();

    emailFocusNode = FocusNode();
    passwordFocusNode = FocusNode();
    firstNameFocusNode = FocusNode();
    lastNameFocusNode = FocusNode();
    phoneFocusNode = FocusNode();

    parentImage.value = initialProfile.avatar;
    firstNameController.text = initialProfile.firstName;

    lastNameController.text = initialProfile.lastName ?? '';
    passwordController.text = '';
    emailController.text = initialProfile.email ?? '';
    phoneController.text = initialProfile.phoneNumber ?? '';
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    firstNameValidator.close();
    lastNameValidator.close();
    passwordValidator.close();
    emailValidator.close();
    firstNameErrorText.close();
    lastNameErrorText.close();
    passwordErrorText.close();
    emailErrorText.close();
    parentImage.close();
    super.onClose();
  }

  String? _validatePassword(String value) {
    return (value.length < 6) ? 'Password must be of 6 characters' : null;
  }

  validate() {
    String error1 = 'Please enter your First Name, Username and Email.';
    String error2 = 'First Name is required.';
    // String error3 = 'Family Name is required';
    String error4 = 'Email is required';
    String error5 = 'Invalid Email address entered';

    if (firstNameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty) {
      if (firstNameController.text.trim().isEmpty) {
        firstNameErrorText.value = error2;
        showErrorMessage(error2);
        return;
      } else if (emailController.text.trim().isEmpty) {
        emailErrorText.value = error4;
        showErrorMessage(error4);
        return;
      } else if (emailController.text.trim().isEmail) {
        emailErrorText.value = error5;
        showErrorMessage(error5);
        return;
      }

      firstNameErrorText.value = error2;
      emailErrorText.value = error4;
      showErrorMessage(error1);
      return;
    }

    if (passwordController.text.isNotEmpty) {
      String? passwordError = _validatePassword(passwordController.text);
      if (passwordError != null) {
        showErrorMessage(passwordError);
        return;
      }
    }

    uploadData();
  }

  Future<String> _getImageData(String path) async {
    CroppedFile file = CroppedFile(path);
    var imageBytes = await file.readAsBytes();
    var base64 = base64Encode(imageBytes);
<<<<<<< HEAD
    return "data:image/png;base64," + base64;
=======
    return "data:image/png;base64,$base64";
>>>>>>> review
  }

  Future<String?> deleteAccount() async {
    isDeleteRequestLoading = true;
    final password = conformDeletePassword;

    String? passwordError = _validatePassword(password);
    if (passwordError != null) {
      isDeleteRequestLoading = false;
      return passwordError;
    }

    _showLoaderDialog();

    final prifileService =
        _myProfileRepository.deleteAccount(password: password);
    String? error;

    await callDataService(
      prifileService,
      onSuccess: (BaseResponse<DeleteParentResponse> response) {
        return null;
      },
      onError: (e) {
        if (e is BaseApiException) {
          if (e.errors != null && e.errors!.values.isNotEmpty) {
            error = '${e.message}\n${e.errors!.values.toList()[0]}';
          } else {
            error = e.message;
          }
        } else {
          error = AppStrings.unknownError.tr;
        }
      },
    );

    isDeleteRequestLoading = false;
    _hideLoaderDialog();
    return error;
  }

  void uploadData() async {
    String? imageData;
    if (isProfilePicPathSet) {
      imageData = await _getImageData(profilePicPath);
    }

    var profileData = _myProfileRepository.updateCurrentUserSettings(
        initialProfile.id,
        firstNameController.text,
        lastNameController.text,
        emailController.text,
        phoneController.text,
        password:
            passwordController.text.isEmpty ? null : passwordController.text,
        imageData: imageData);

    callDataService(
      profileData,
      onSuccess: _handleEditProfileSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);

          if (e.errors != null) {
            if (e.errors!.keys.toList().contains('email')) {
              emailErrorText.value = e.errors!['email']![0];
              emailValidator.value = true;
            }
            if (e.errors!.keys.toList().contains('password')) {
              passwordErrorText.value = e.errors!['password']![0];
              passwordValidator.value = true;
            }
          }
        } else if (e is BaseException) {
          showMessage(e.message);

          firstNameErrorText.value = e.message;
          passwordErrorText.value = e.message;
          emailErrorText.value = e.message;
          firstNameValidator.value = true;
          passwordValidator.value = true;
          emailValidator.value = true;
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleEditProfileSuccess(BaseResponse<UserResponse> response) async {
    _localStorage.secureStorageWrite(
      key: "user_email",
      value: response.data.email,
    );
    _localDataSource.cacheUserDataResponse(response.data);

    Get.back();
  }

  _hideLoaderDialog() {
    Get.back();
  }

  _showLoaderDialog() {
    if (Get.context == null) {
      return;
    }
    AlertDialog alert = const AlertDialog(
      backgroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      content: Loading(),
    );
    showDialog(
      barrierDismissible: true,
      context: Get.context!,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  Future<void> showPicturePickerDialog(BuildContext context) async {
    CustomAlertDialog.showPictureDialog(
      context,
      onSubmitClicked: (source) {
        takePhoto(source);
      },
    );
  }
}
