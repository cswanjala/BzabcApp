import 'package:bzabcflutter/app/core/base/base_remote_source.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/homerooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/online_students.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teachers_response.dart';

import 'package:bzabcflutter/app/data/remote/school_remote_data_source/school_remote_data_source.dart';

import '/app/network/dio_provider.dart';

class SchoolRemoteDataSourceImpl extends BaseRemoteSource
    implements SchoolRemoteDataSource {
  // Get school details (for admins only)
  @override
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolDetailsA(int schoolId) {
    var endpoint = "${DioProvider.baseUrl}/school?schoolId=1";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  //Get schools list (for admins only)
  @override
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolsListA() {
    var endpoint = "${DioProvider.baseUrl}/schools";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  // Get school homerooms (Not for student) WORKING
  @override
  Future<BaseResponse<HomeroomsResponse>> getSchoolsHomerooms() {
    var endpoint = "${DioProvider.baseUrl}/schools/homerooms";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<HomeroomsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  // Get school classrooms (Not for student) WORKING
  // @override
  // Future<BaseResponse<ClassroomsResponse>> getSchoolsClassrooms() {
  //   var endpoint = "${DioProvider.baseUrl}schools/classrooms";
  //   var dioCall = dioClient.get(endpoint);

  //   try {
  //     return callApiWithErrorParser(dioCall).then(
  //       (response) => BaseResponse<ClassroomsResponse>.fromJson(response.data),
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

// Get school teachers
  @override
  Future<BaseResponse<TeachersResponse>> getSchoolTeachers() {
    var endpoint = "${DioProvider.baseUrl}/schools/teachers";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<TeachersResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

// Get school students
  @override
  Future<BaseResponse<StudentResponse>> getSchoolStudents() {
    var endpoint = "${DioProvider.baseUrl}/schools/students";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<StudentResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  // Get number of online students
  @override
  Future<BaseResponse<OnlineStudentsResponse>> getOnlineStudents() {
    var endpoint = "${DioProvider.baseUrl}/schools/online-students";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<OnlineStudentsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomsResponse>> getSchoolsClassrooms() {
<<<<<<< HEAD
    // 
=======
    // : implement getSchoolsClassrooms
>>>>>>> review
    throw UnimplementedError();
  }
}
