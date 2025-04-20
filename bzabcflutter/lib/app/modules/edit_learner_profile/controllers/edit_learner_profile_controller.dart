// ignore_for_file: empty_catches

import 'dart:convert';

import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/widget/core/alertDialog.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_info_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/modules/image_upload/controllers/image_upload_controller.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EditLearnerProfileController extends ImageUploadController {
  final StudentsRepository _studentsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final pagingController = PagingController<BaseResponse<UserResponse>>();

  late TextEditingController firstNameController,
      lastNameController,
      birthdayController,
      middleNameController;

  late FocusNode firstNameFocusNode,
      lastNameFocusNode,
      middleNameFocusNode,
      birthdayFocusNode;

  final StudentResponse _initialProfile = Get.arguments;

  var studentImage = ''.obs;
  var studentName = ''.obs;
  var firstNameErrorText = ''.obs;
  var middleNameErrorText = ''.obs;
  var lastNameErrorText = ''.obs;
  var birthdayErrorText = ''.obs;
  dynamic dobFormatter;

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();

    studentImage.value = _initialProfile.avatar ?? '';
    studentName.value = _initialProfile.name;
    firstNameController = TextEditingController();
    middleNameController = TextEditingController();
    lastNameController = TextEditingController();
    birthdayController = TextEditingController();

    firstNameFocusNode = FocusNode();
    middleNameFocusNode = FocusNode();
    lastNameFocusNode = FocusNode();
    birthdayFocusNode = FocusNode();

    firstNameController.text = _initialProfile.firstName;
    middleNameController.text = '';
    lastNameController.text = _initialProfile.lastName ?? '';
    birthdayController.text = _initialProfile.birthday ?? '';

    dobFormatter = MaskTextInputFormatter(
      mask: '####-##-##',
      filter: {"#": RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.eager,
    );
  }

  @override
  void onReady() {
    super.onReady();

    getStudentData(_initialProfile.id);
  }

  @override
  void dispose() {
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    birthdayController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    firstNameErrorText.close();
    middleNameErrorText.close();
    lastNameErrorText.close();
    birthdayErrorText.close();
    studentImage.close();
    studentName.close();

    super.onClose();
  }

  validate(context) {
    String error2 = 'First Name is required.';
<<<<<<< HEAD
    // String error3 = 'Family Name is required';
=======
>>>>>>> review
    String errorWrongDate = 'YYYY-MM-DD date format is required';

    if (firstNameController.text.trim().isEmpty) {
      if (firstNameController.text.trim().isEmpty) {
        firstNameErrorText.value = error2;
        showErrorMessage(error2);
        return;
      }
      //  else if (lastNameController.text.trim().isEmpty) {
      //   lastNameErrorText.value = error3;
      //   showErrorMessage(error3);
      //   return;
      // }
    }

    if (birthdayController.text.trim().isNotEmpty) {
      var isError = false;

      final dateParts = birthdayController.text.split('-');
      if (dateParts.length != 3 ||
          dateParts[0].length != 4 ||
          dateParts[1].length != 2 ||
          dateParts[2].length != 2) {
        isError = true;
      } else {
        final year = int.tryParse(dateParts[0]);
        final month = int.tryParse(dateParts[1]);
        final day = int.tryParse(dateParts[2]);
        if (year == null ||
            month == null ||
            day == null ||
            month > 12 ||
            day > 31) {
          isError = true;
        }
      }

      if (isError) {
        birthdayErrorText.value = errorWrongDate;
        showErrorMessage(errorWrongDate);
        return;
      }
    }

    uploadData();
  }

  void getStudentData(int studentId) async {
    if (!pagingController.canLoadNextPage()) return;
    pagingController.isLoadingPage = true;

    var studentsData = _studentsRepository.getStudentDetails(studentId);

    callDataService(studentsData,
        onSuccess: (BaseResponse<StudentInfoResponse> data) {
      firstNameController.text = data.data.firstName;
      lastNameController.text = data.data.lastName;
      birthdayController.text =
          data.data.birthday != null ? '${data.data.birthday}' : '';
      studentImage.value = data.data.avatar;
      studentName.value = data.data.name;
      update();
    }, onError: (e) {
<<<<<<< HEAD
      if (kDebugMode) {
        print(e);
      }
=======
>>>>>>> review
    });

    pagingController.isLoadingPage = false;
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

  void uploadData() async {
    String? imageData;
    if (isProfilePicPathSet) {
      imageData = await _getImageData(profilePicPath);
    }

    var studentData = _studentsRepository.updateStudentAccount(
      id: _initialProfile.id,
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      birthday: birthdayController.text,
      avatarCropped: imageData,
    );

    callDataService(
      studentData,
      onSuccess: _handleEditProfileSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);

          firstNameErrorText.value = e.message;
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleEditProfileSuccess(BaseResponse<void> response) async {
    try {
      Get.find<LearnersController>().getStudents();
    // ignore: empty_catches
    } catch (e) {}

    Get.back();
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
