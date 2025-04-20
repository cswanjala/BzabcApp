// ignore_for_file: empty_catches

import 'dart:convert';

import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/utils/datetime_utils.dart';
import 'package:bzabcflutter/app/core/widget/core/alertDialog.dart';
import 'package:bzabcflutter/app/data/model/students/student_info_response.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/modules/enrollments/controllers/enrollments_controller.dart';
import 'package:bzabcflutter/app/modules/image_upload/controllers/image_upload_controller.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';

class AddLearnerProfileController extends ImageUploadController {

  final pagingController = PagingController<BaseResponse<StudentInfoResponse>>();
  final StudentsRepository _studentsRepository = Get.find(tag: (StudentsRepository).toString());
  final LearnersController _learnersController = Get.find<LearnersController>();
  final EnrollmentsController _enrollmentController = Get.find<EnrollmentsController>();

  final PageController pageController = PageController();

  late TextEditingController nameController, ageController;
  late FocusNode nameFocusNode, ageFocusNode;
  var nameErrorText = ''.obs;
  var ageErrorText = ''.obs;
  Rx<bool> canAddLearnerPush = true.obs;
  final maxAge = 11;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    ageController = TextEditingController();
    nameFocusNode = FocusNode();
    ageFocusNode = FocusNode();
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    nameErrorText.close();
    ageErrorText.close();
    super.onClose();
  }

  Future<String> _getImageData(String path) async {
<<<<<<< HEAD
    CroppedFile file = CroppedFile(path);

    var imageBytes = await file.readAsBytes();
    var base64 = base64Encode(imageBytes);

=======
    final file = CroppedFile(path);
    final imageBytes = await file.readAsBytes();
    final base64 = base64Encode(imageBytes);
>>>>>>> review
    return "data:image/png;base64," + base64;
  }

  void validate() {
    const error1 = 'Name is required';
    const error2 = 'Age is required';
    canAddLearnerPush.value = false;

    if (nameController.text.trim().isEmpty) {
      nameErrorText.value = error1;
      showErrorMessage(error1);
      canAddLearnerPush.value = true;
      return;
    } else {
      nameErrorText.value = '';
    }

    if (ageController.text.trim().isEmpty) {
      ageErrorText.value = error2;
      showErrorMessage(error2);
      canAddLearnerPush.value = true;
      return;
    } else {
      ageErrorText.value = '';
    }

    _uploadData();
  }

  void _uploadData() async {
    if (!pagingController.canLoadNextPage()) return;
    pagingController.isLoadingPage = true;
    nameErrorText.value = "";
    ageErrorText.value = "";

    String? imageData;
    if (isProfilePicPathSet) {
      imageData = await _getImageData(profilePicPath);
    }

    final dateOfBirth = DateTimeUtils.apiDayFormat(DateTime(
        DateTime.now().year - (int.tryParse(ageController.text) ?? 0), 1, 1));

    String firstName = nameController.text;
    String? lastName;

    final parts = firstName.split(RegExp(r"\s+"));
    if (parts.length >= 2) {
      firstName = parts[0];
      lastName = parts[1];
    }

    final studentData = _studentsRepository.addNewStudentAccount(
      firstName: firstName,
      lastName: lastName,
      dateOfBirth: dateOfBirth,
      avatarCropped: imageData,
    );

    callDataService(
      studentData,
      onSuccess: _handleSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showErrorMessage(e.message);
          if (e.errors != null && e.errors!.containsKey('firstName')) {
            nameErrorText.value = e.errors!['firstName']![0];
          }
        } else if (e is BaseException) {
          showErrorMessage(e.message);
          nameErrorText.value = e.message;
        }
        canAddLearnerPush.value = true;
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleSuccess(BaseResponse<void> response) {
    try {
      _enrollmentController.purchasedSubsriptionWithAwailableStudents();
      _learnersController.getStudents();
      _learnersController.getStudentsFromParents();
      showSuccessMessage(
<<<<<<< HEAD
          "${nameController.text} Added to Learners Successfully!",
          duration: 5);
    // ignore: empty_catches
    } catch (e) {}
    canAddLearnerPush.value = true;
   // Get.back();
      Get.offAndToNamed(Routes.enrollments);
=======
        "${nameController.text} Added to Learners Successfully!",
        duration: 5,
      );
    } catch (_) {}
    canAddLearnerPush.value = true;
    Get.offAndToNamed(Routes.Enrollments);
>>>>>>> review
  }

  void onAgeSubmitter(String value) {
    final age = int.tryParse(value.trim());
    if (age == null || age > maxAge) {
      ageController.text = '';
      showErrorMessage('Please add a child below 11 years old');
    }
  }

  void incrementAge(BuildContext context) {
    if (ageController.text.trim().isEmpty) ageController.text = '0';
    final intAge = int.parse(ageController.text) + 1;
    if (intAge > maxAge) {
      showErrorMessage('Please add a child below 11 years old');
      return;
    }
    ageController.text = intAge.toString();
  }

  void decrementAge(BuildContext context) {
    if (ageController.text.trim().isEmpty || ageController.text == '0') return;
    ageController.text = (int.parse(ageController.text) - 1).toString();
  }

  Future<void> showPicker(BuildContext context) async {
    showErrorMessage('');
    CustomAlertDialog.showAgePicker(
      context,
      onCancelClicked: () => Get.back(),
      onSubmitClicked: (index) {
        ageController.text = '${index + 1}';
        ageErrorText.value = '';
        Get.back();
      },
    );
  }

  Future<void> showPicturePickerDialog(BuildContext context) async {
    CustomAlertDialog.showPictureDialog(
      context,
      onSubmitClicked: (source) => takePhoto(source),
    );
  }
}
