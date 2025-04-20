import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_reports_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_details_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_info_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_delete_response.dart';
import 'package:bzabcflutter/app/data/remote/students_remote_data_source/students_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';

import 'package:get/get.dart';

class StudentsRepositoryImpl implements StudentsRepository {
  final StudentsRemoteDataSource _studentRemoteSource =
      Get.find(tag: (StudentsRemoteDataSource).toString());

  @override
  Future<BaseResponse<StudentDeleteResponse>> deleteStudentById(int id) {
    return _studentRemoteSource.deleteStudentById(id);
  }

  @override
  Future<BaseResponse<StudentInfoResponse>> getCurrentStudentInfo() {
    return _studentRemoteSource.getCurrentStudentInfo();
  }

  @override
  Future<BaseResponse<StudentReportResponse>> getCurrentStudentReport() {
    return _studentRemoteSource.getCurrentStudentReport();
  }

  @override
  Future<BaseResponse<StudentReportsDetailsResponse>>
      getCurrentStudentReportDetails(int studentId, int classroomId) {
    return _studentRemoteSource.getCurrentStudentReportDetails(
        studentId, classroomId);
  }

  @override
  Future<BaseResponse<StudentInfoResponse>> getStudentDetails(int id) {
    return _studentRemoteSource.getStudentDetails(id);
  }

  @override
  Future<BaseResponse<StudentListResponse>> getStudentsList() {
    return _studentRemoteSource.getStudentsList();
  }

  @override
  Future<BaseResponse<StudentFromParentListResponse>>
      getStudentsFromParentsList() {
    return _studentRemoteSource.getStudentsFromParentsList();
  }

  @override
  Future<BaseResponse<StudentReportsDataResponse>> getStudentReportsById(
      int id) {
    return _studentRemoteSource.getStudentReportsById(id);
  }

  @override
  Future<BaseResponse<void>> addNewStudentAccount(
      {required String firstName,
      String? lastName,
      required String dateOfBirth,
      required String? avatarCropped}) {
    return _studentRemoteSource.addNewStudentAccount(
      firstName: firstName,
      lastName: lastName,
      dateOfBirth: dateOfBirth,
      avatarCropped: avatarCropped,
    );
  }

  @override
  Future<BaseResponse<void>> updateStudentAccount(
      {required int id,
      required String firstName,
      required String lastName,
      required String birthday,
      String? avatarCropped}) {
    return _studentRemoteSource.updateStudentAccount(
        id: id,
        firstName: firstName,
        lastName: lastName,
        birthday: birthday,
        avatarCropped: avatarCropped);
  }
}
