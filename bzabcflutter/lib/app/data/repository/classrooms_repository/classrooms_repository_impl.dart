// import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source.dart';
// import 'package:bzabcflutter/app/data/repository/classrooms_repository.dart';
// import 'package:get/get.dart';
// import '/app/data/model/github_project_search_response.dart';

import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classroom_details_response.dart';

import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source/classrooms_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/classrooms_repository/classrooms_repository.dart';

import 'package:get/get.dart';

class ClassroomsRepositoryImpl implements ClassroomsRepository {
  final ClassroomRemoteDataSource _remoteSource =
      Get.find(tag: (ClassroomRemoteDataSource).toString());

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> getClassrooms() {
    return _remoteSource.getClassrooms();
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> createClassroom(
      String crmName,
      String crmStartDate,
      String crmEndDate,
      String crmEnrollmentStartDate,
      String crmEnrollmentEndDate,
      int crmCourse) {
    return _remoteSource.createClassroom(crmName, crmStartDate, crmEndDate,
        crmEnrollmentStartDate, crmEnrollmentEndDate, crmCourse);
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> assignClassroomCourseCredit(
      int creditId, int studentId) {
    return _remoteSource.assignClassroomCourseCredit(creditId, studentId);
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomScheduleLesson(
      String classroomId, String lessonId, String attDate) {
    return _remoteSource.classroomScheduleLesson(
        classroomId, lessonId, attDate);
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdateSchedule(
      int classroomId,
      String scheduleType,
      String days,
      String weeks,
      String startDate,
      String endDate) {
    return _remoteSource.classroomUpdateSchedule(
        classroomId, scheduleType, days, weeks, startDate, endDate);
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomResetSchedule(
      int classroomId) {
    return _remoteSource.classroomResetSchedule(classroomId);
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
    return _remoteSource.classroomUpdate(classroomId, crmName, crmStartDate,
        crmEndDate, crmEnrollmentStartDate, crmEnrollmentEndDate, crmCourse);
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomDelete(
      int classroomId) {
    return _remoteSource.classroomDelete(classroomId);
  }

  @override
  Future<BaseResponse<ClassroomDetailsResponse>> classroomDetails(
      int classroomId) {
    return _remoteSource.classroomDetails(classroomId);
  }
}
