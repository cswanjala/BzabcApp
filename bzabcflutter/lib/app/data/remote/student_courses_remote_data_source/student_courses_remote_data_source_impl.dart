import 'dart:convert';
import 'dart:io';

import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_progress_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';

import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import 'package:dio/dio.dart';

import '/app/core/base/base_remote_source.dart';

class StudentCoursesRemoteDataSourceImpl extends BaseRemoteSource
    implements StudentCoursesRemoteDataSource {
  @override
  Future<BaseResponse<StudentClassroomReportsResponse>> getClassroomReports(
      {required int id}) {
    var endpoint =
        "${DioProvider.baseUrl}/student-courses/reports/" + id.toString();
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentClassroomReportsResponse>.fromJson(
              response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentClassRoomsResponse>> getClassrooms() {
    var endpoint = "${DioProvider.baseUrl}/student-courses/classrooms";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentClassRoomsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SuccessResponse>> getTrackingPingStatus() {
    var endpoint = "${DioProvider.baseUrl}/student-courses/tracking-ping";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<SuccessResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentProgressResponse>> postStudentProgress(
      {required int classroomId,
      required int lessonId,
      required int score,
      dynamic data}) {
    var endpoint = "${DioProvider.baseUrl}/student-courses/progress";
    var dioCall = dioClient.post(endpoint, data: {
      "classroomId": classroomId,
      "lessonId": lessonId,
      "score": score,
      "data": data.toString(),
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentProgressResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CourseTemplate> getClassroomTemplate({required String url}) async {
    var endpoint = url;
    try {
      var dioCall = Dio().get(endpoint);

      return callApiWithErrorParser(dioCall).then(
          (response) => CourseTemplate.fromJson(json.decode(response.data)));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CourseTemplate> getClassroomTemplateFromFile(
      {required File file}) async {
    try {
      String contents = await file.readAsString();

      return CourseTemplate.fromJson(json.decode(contents));
    } catch (e) {
      rethrow;
    }
  }
}
