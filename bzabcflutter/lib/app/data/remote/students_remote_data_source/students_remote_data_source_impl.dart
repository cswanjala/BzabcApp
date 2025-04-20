import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_reports_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_details_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_info_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_delete_response.dart';
import 'package:bzabcflutter/app/data/remote/students_remote_data_source/students_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import '/app/core/base/base_remote_source.dart';

class StudentsRemoteDataSourceImpl extends BaseRemoteSource
    implements StudentsRemoteDataSource {
  @override
  Future<BaseResponse<void>> addNewStudentAccount(
      {required String firstName,
      String? lastName,
      required String dateOfBirth,
      required String? avatarCropped}) {
    var endpoint = "${DioProvider.baseUrl}/students";
    var data = {"birthday": dateOfBirth, "firstName": firstName};
    if (lastName != null) {
      data["lastName"] = lastName;
    }

    if (avatarCropped != null) {
      data["avatarCropped"] = avatarCropped;
    }
    var dioCall = dioClient.post(endpoint, data: data);

    try {
      return callApiWithErrorParser(dioCall).then((response) => BaseResponse(
          data: SuccessResponse(success: true), meta: [response.data]));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentDeleteResponse>> deleteStudentById(int id) {
    var endpoint = "${DioProvider.baseUrl}/students/$id";
    var dioCall = dioClient.delete(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentDeleteResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentInfoResponse>> getCurrentStudentInfo() {
    var endpoint = "${DioProvider.baseUrl}/students/my";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentInfoResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentReportResponse>> getCurrentStudentReport() {
    var endpoint = "${DioProvider.baseUrl}/students/my";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentReportResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentReportsDetailsResponse>>
      getCurrentStudentReportDetails(int studentId, int classroomId) {
    var endpoint =
        "${DioProvider.baseUrl}/students/report-details/$studentId/$classroomId";
    var dioCall = dioClient.get(endpoint, queryParameters: {"assoc": 1});

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentReportsDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentInfoResponse>> getStudentDetails(int id) {
    var endpoint = "${DioProvider.baseUrl}/students/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentInfoResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentListResponse>> getStudentsList() {
    var endpoint = "${DioProvider.baseUrl}/students";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentListResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentFromParentListResponse>>
      getStudentsFromParentsList() {
    var endpoint = "${DioProvider.baseUrl}/student-parents/students";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentFromParentListResponse>.fromJson(response.data));
      // return callApiWithErrorParser(dioCall).then((response) => BaseResponse<StudentFromParentListResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<void>> updateStudentAccount(
      {required int id,
      required String firstName,
      required String lastName,
      required String birthday,
      String? avatarCropped}) {
    var endpoint = "${DioProvider.baseUrl}/students/$id";

    final data = {
      "id": id,
      "firstName": firstName,
      "lastName": lastName,
      "birthday": birthday,
    };

    if (avatarCropped != null) {
      data['avatarCropped'] = avatarCropped;
    }

    var dioCall = dioClient.put(endpoint, data: data);
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse(data: SuccessResponse(success: true), meta: []));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentReportsDataResponse>> getStudentReportsById(
      int id) {
    var endpoint = "${DioProvider.baseUrl}/students/reports/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentReportsDataResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
