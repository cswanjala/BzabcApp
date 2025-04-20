import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parents_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/repository/parents_repository/parents_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class ListOfParentAndStudentController extends BaseController {
  final pagingController = PagingController();

  var studentsList = [].obs;
  final StudentsRepository _studentRepository =
      Get.find(tag: (StudentsRepository).toString());

  var parentsList = [].obs;
  final ParentsRepository _parentRepository =
      Get.find(tag: (ParentsRepository).toString());

  var showStudentsTab = false.obs;

  void changeListTab(bool isShowStudent) {
    // showStudentsTab.value = isShowStudent;
    isShowStudent ? getStudentsList() : getParentsList();
  }

  @override
  void onInit() {
<<<<<<< HEAD
    if (kDebugMode) {
      print("Inside the Init of the Transaction");
    }
=======
>>>>>>> review
    super.onInit();
    getStudentsList();
  }

  @override
  void onClose() {
    studentsList.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }

  void getStudentsList() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var _studentList = _studentRepository.getStudentsList();

    callDataService(_studentList, onSuccess: _handleStudentsList, onError: (e) {
      if (e is AppException) {
        showErrorMessage(e.message);
      }
    });

    pagingController.isLoadingPage = false;
  }

  void _handleStudentsList(BaseResponse<StudentListResponse> response) async {
    for (var element in response.data.data) {
      studentsList.add(element);
    }

    showStudentsTab.value = true;
    update();
    return;
  }

  void getParentsList() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var _parentsList = _parentRepository.getParentslist();

    callDataService(_parentsList, onSuccess: _handleParentsList, onError: (e) {
      if (e is AppException) {
        showErrorMessage(e.message);
      }
    });

    pagingController.isLoadingPage = false;
  }

  void _handleParentsList(BaseResponse<ParentsListResponse> response) async {
    for (var element in response.data.data) {
      parentsList.add(element); //CurrentSchoolResponse
    }

    showStudentsTab.value = false;
    update();
    return;
  }
}
