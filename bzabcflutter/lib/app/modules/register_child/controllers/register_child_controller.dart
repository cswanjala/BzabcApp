import 'dart:convert';

import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/utils/datetime_utils.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/signup_repository/signup_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/modules/image_upload/controllers/image_upload_controller.dart';
import 'package:bzabcflutter/app/modules/register_parent/controllers/register_parent_controller.dart';
import 'package:bzabcflutter/app/network/exceptions/api_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bzabcflutter/app/core/widget/core/alertDialog.dart';
import 'package:image_cropper/image_cropper.dart';

class RegisterChildController extends ImageUploadController
    with GetSingleTickerProviderStateMixin {
  final pagingController = PagingController();
  final GlobalKey<FormState> registerChildFormKey = GlobalKey<FormState>();

  late TextEditingController nameController, ageController;

  late FocusNode nameFocusNode, ageFocusNode;

  late FocusNode emailFocusNode, passwordFocusNode;
  final SignupRepository _signupRepository =
      Get.find(tag: (SignupRepository).toString());
  final RegisterParentController _registerParentController =
      Get.find<RegisterParentController>();

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());
  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());

  late AnimationController avatarController;
  late Animation avatarAnimation;

  var ageValidator = false.obs;
  var usernameValidator = false.obs;

  Rx<bool> canPushNext = true.obs;

  var ageErrorText = ''.obs;
  var nameErrorText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    ageController = TextEditingController();
    nameFocusNode = FocusNode();
    ageFocusNode = FocusNode();
    _avatarAnimationSetup();
  }

<<<<<<< HEAD

=======
>>>>>>> review
  @override
  void onClose() {
    nameController.dispose();
    ageController.dispose();
    nameFocusNode.dispose();
    ageFocusNode.dispose();
    ageValidator.close();
    usernameValidator.close();
    canPushNext.close();
    ageErrorText.close();
    nameErrorText.close();
    super.onClose();
  }

  void _avatarAnimationSetup() {
<<<<<<< HEAD
    avatarController =
        AnimationController(duration: const Duration(milliseconds: 700), vsync: this);
=======
    avatarController = AnimationController(
        duration: const Duration(milliseconds: 700), vsync: this);
>>>>>>> review

    avatarAnimation = Tween(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: avatarController, curve: Curves.fastOutSlowIn))
      ..addListener(() {
        update();
      });
  }

  Future<String> _getImageData(String path) async {
    CroppedFile file = CroppedFile(path);
    var imageBytes = await file.readAsBytes();
<<<<<<< HEAD
    var base64 =  base64Encode(imageBytes);
=======
    var base64 = base64Encode(imageBytes);
>>>>>>> review
    return "data:image/png;base64," + base64;
  }

  void checkValidation() async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();
    if (!pagingController.canLoadNextPage()) return;
    pagingController.isLoadingPage = true;
    ageValidator.value = false;
    usernameValidator.value = false;
    canPushNext.value = false;

    ageErrorText.value = "";
    nameErrorText.value = "";

    String? imageData;
    if (isProfilePicPathSet) {
      imageData = await _getImageData(profilePicPath);
    }

    var signupData = _signupRepository.signUpParent(
      parentEmail: _registerParentController.emailController.text,
      parentPassword: _registerParentController.passwordController.text,
      studentUsername: nameController.text +
          "+" +
          _registerParentController.emailController.text,
      studentPassword: _registerParentController.passwordController.text,
      studentDateOfBirth: DateTimeUtils.apiDayReverseFormat(
        DateTime(
          DateTime.now().year - int.parse(ageController.text),
          DateTime.now().month,
          DateTime.now().day,
        ),
      ),
      studentFirstName: nameController.text,
      studentAvatar: imageData,
      studentAge: int.parse(ageController.text),
    );

    callDataService(
      signupData,
      onSuccess: _handleSignupSuccess,
      onError: (e) {
        canPushNext.value = true;
        String? errorMessage;
        if (e is ApiException) {
<<<<<<< HEAD

          if (e.errors != null) {

=======
          if (e.errors != null) {
>>>>>>> review
            if (e.errors!.keys.toList().contains('step2')) {
              if ((e.errors!['step2'] as Map<String, dynamic>)
                  .keys
                  .toList()
                  .contains('email')) {
                nameErrorText.value =
                    (e.errors!['step2'] as Map<String, dynamic>)['email']![0];
                errorMessage = nameErrorText.value;
                usernameValidator.value = true;
              }

              if ((e.errors!['step2'] as Map<String, dynamic>)
                  .keys
                  .toList()
                  .contains('username')) {
                nameErrorText.value = (e.errors!['step2']
                    as Map<String, dynamic>)['username']![0];
                errorMessage = nameErrorText.value;
                usernameValidator.value = true;
              }

              if ((e.errors!['step2'] as Map<String, dynamic>)
                  .keys
                  .toList()
                  .contains('firstName')) {
                nameErrorText.value = (e.errors!['step2']
                    as Map<String, dynamic>)['firstName']![0];
                errorMessage = nameErrorText.value;
                usernameValidator.value = true;
              }
            }
          }
        }
        showMessage(errorMessage ?? 'An error occured: unknown.');
      },
    );
    pagingController.isLoadingPage = false;
  }

  void _handleSignupSuccess(BaseResponse<TokenResponse> response) async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();
    canPushNext.value = true;

    if (response.data.token != null && response.data.refreshToken != null) {
      await _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token,
        "refresh_token": response.data.refreshToken,
        "expire_at": response.data.expiresAt ?? 0
      });

      BaseResponse<UserResponse> userData = await _userRepository.getUserData();

      await _localStorage.secureStorageWriteMultipe(values: {
        "user_role": userData.data.roles[0].roleId.toString(),
        "user_email": userData.data.email,
        "user_id": userData.data.id.toString()
      });

      await _localDataSource.cacheUserDataResponse(userData.data);

<<<<<<< HEAD
      Get.offNamed(Routes.registerTransactions, arguments: 3);
=======
      Get.offNamed(Routes.RegisterTransitions, arguments: 3);
>>>>>>> review
    } else {
      showErrorMessage("token not valid");
    }

    return;
  }

  void registerChild() {
    checkValidation();
  }

  validate(context) {
    String error1 = 'Please enter your child name and age';
    String error2 = 'Child Name is required.';
    String error3 = 'Child Age is required';
    canPushNext.value = false;

    if (nameController.text.trim().isEmpty ||
        ageController.text.trim().isEmpty) {
      if (nameController.text.trim().isEmpty) {
        showErrorMessage(error2);
        canPushNext.value = true;

        nameErrorText.value = error2;
        return;
      } else if (ageController.text.trim().isEmpty) {
        ageErrorText.value = error3;
        showErrorMessage(error3);
        canPushNext.value = true;

        return;
      }
      nameErrorText.value = error2;
      ageErrorText.value = error3;
      showErrorMessage(error1);
      canPushNext.value = true;

      return;
    } else {
      registerChild();
    }
  }

  incrementAge(context) {
    if (ageController.text.trim().isEmpty) ageController.text = '0';
    ageController.text = (int.parse(ageController.text) + 1).toString();
  }

  decrementAge(context) {
    if (ageController.text.trim().isEmpty || ageController.text == '0') return;
    ageController.text = (int.parse(ageController.text) - 1).toString();
  }

  showPicker(BuildContext context) async {
    CustomAlertDialog.showAgePicker(context, onCancelClicked: () {
      Get.back();
    }, onSubmitClicked: ((index) {
      ageController.text = '${index + 1}';
      ageErrorText.value = '';
      Get.back();
    }));
  }

  showPicturePickerDialog(BuildContext context) async {
    CustomAlertDialog.showPictureDialog(
      context,
      onSubmitClicked: (source) {
        takePhoto(source);
      },
    );
  }
}
