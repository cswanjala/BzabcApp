import 'package:bzabcflutter/app/core/base/base_remote_source.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classroom_details_response.dart';

import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source/classrooms_remote_data_source.dart';

import '/app/network/dio_provider.dart';

class ClassroomsRemoteDataSourceImpl extends BaseRemoteSource
    implements ClassroomRemoteDataSource {
  @override
  Future<BaseResponse<ClassroomDetailsResponse>> getClassrooms() {
    var endpoint = "${DioProvider.baseUrl}/classroom";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> createClassroom(
      String crmName,
      String crmStartDate,
      String crmEndDate,
      String crmEnrollmentStartDate,
      String crmEnrollmentEndDate,
      int crmCourse) {
    var endpoint = "${DioProvider.baseUrl}/classroom";
    var dioCall = dioClient.post(endpoint, data: {
      "crmName": crmName,
      "crmStartDate": crmStartDate,
      "crmEndDate": crmEndDate,
      "crmEnrollmentStartDate": crmEnrollmentStartDate,
      "crmEnrollmentEndDate": crmEnrollmentEndDate,
      "crmCourse": crmCourse,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> assignClassroomCourseCredit(
      int creditId, int studentId) {
    var endpoint = "${DioProvider.baseUrl}/classroom/assign/course-credit";
    var dioCall = dioClient.post(endpoint, data: {
      "creditId": creditId,
      "studentId": studentId,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomScheduleLesson(
      String classroomId, String lessonId, String attDate) {
    var endpoint = "${DioProvider.baseUrl}/classroom/schedule-lesson";
    var dioCall = dioClient.post(endpoint, data: {
      "classroomId": classroomId,
      "lessonId": lessonId,
      "attDate": attDate,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdateSchedule(
      int classroomId,
      String scheduleType,
      String days,
      String weeks,
      String startDate,
      String endDate) {
    var endpoint = "${DioProvider.baseUrl}/classroom/schedule/$classroomId";
    var dioCall = dioClient.post(endpoint, data: {
      "scheduleType": scheduleType,
      "days": days,
      "weeks": weeks,
      "startDate": startDate,
      "endDate": endDate,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomResetSchedule(
      int classroomId) {
    var endpoint =
        "${DioProvider.baseUrl}/classroom/reset-schedule/$classroomId";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdate(
      int classroomId,
      String crmName,
      String crmStartDate,
      String crmEndDate,
      String crmEnrollmentStartDate,
      String crmEnrollmentEndDate,
      String crmCourse) {
    var endpoint = "${DioProvider.baseUrl}/classroom/$classroomId";
    var dioCall = dioClient.put(endpoint, data: {
      "crmName": crmName,
      "crmStartDate": crmStartDate,
      "crmEndDate": crmEndDate,
      "crmEnrollmentStartDate": crmEnrollmentStartDate,
      "crmEnrollmentEndDate": crmEnrollmentEndDate,
      "crmCourse": crmCourse,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomDelete(
      int classroomId) {
    var endpoint = "${DioProvider.baseUrl}/classroom/$classroomId";
    var dioCall = dioClient.delete(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomDetails(
      int classroomId) {
    var endpoint = "${DioProvider.baseUrl}/classroom/$classroomId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ClassroomDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
