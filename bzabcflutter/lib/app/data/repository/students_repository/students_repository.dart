import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_reports_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_delete_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_info_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_details_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_response.dart';

abstract class StudentsRepository {
  Future<BaseResponse<StudentListResponse>> getStudentsList();
  Future<BaseResponse<StudentFromParentListResponse>>
      getStudentsFromParentsList();
  Future<BaseResponse<StudentInfoResponse>> getCurrentStudentInfo();
  Future<BaseResponse<StudentReportResponse>> getCurrentStudentReport();
  Future<BaseResponse<StudentInfoResponse>> getStudentDetails(int id);
  Future<BaseResponse<StudentReportsDetailsResponse>>
      getCurrentStudentReportDetails(int studentId, int classroomId);

  Future<BaseResponse<void>> addNewStudentAccount(
      {required String firstName,
      String? lastName,
      required String dateOfBirth,
      required String? avatarCropped});

  Future<BaseResponse<void>> updateStudentAccount(
      {required int id,
      required String firstName,
      required String lastName,
      required String birthday,
      String? avatarCropped});

  Future<BaseResponse<StudentDeleteResponse>> deleteStudentById(int id);

  // Get student's personal report (available for schools and parents)
  Future<BaseResponse<StudentReportsDataResponse>> getStudentReportsById(
      int id);
}
