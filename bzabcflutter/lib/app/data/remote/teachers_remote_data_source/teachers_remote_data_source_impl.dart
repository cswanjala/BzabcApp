import 'package:bzabcflutter/app/core/base/base_remote_source.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_list_students_report_response.dart';
import 'package:bzabcflutter/app/data/remote/teachers_remote_data_source/teachers_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';

class TeachersRemoteDataSourceImpl extends BaseRemoteSource
    implements TeachersRemoteDataSource {
  @override
  Future<BaseResponse<CurrentSchoolResponse>> getKTeacherDataById() {
    /// Need to Declare the the ID in the Teachers Repo
    var endpoint = "${DioProvider.baseUrl}/teachers/[${'Teacher_ID'}]";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getTeacherslist() {
    var endpoint = "${DioProvider.baseUrl}/teachers";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TeacherListStudentsReportResponse>>
      getTeacherStudentReportList() {
    var endpoint = "${DioProvider.baseUrl}/reports/students";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<TeacherListStudentsReportResponse>.fromJson(
              response.data));
    } catch (e) {
      rethrow;
    }
  }
}
