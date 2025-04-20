import 'dart:io';

import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_progress_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';

import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:path/path.dart';
import 'package:get/get.dart';

class StudentCoursesRepositoryImpl implements StudentCoursesRepository {
  final StudentCoursesRemoteDataSource _studentCoursesRemoteSource =
      Get.find(tag: (StudentCoursesRemoteDataSource).toString());

  @override
  Future<BaseResponse<StudentClassroomReportsResponse>> getClassroomReports(
      {required int id}) {
    return _studentCoursesRemoteSource.getClassroomReports(id: id);
  }

  @override
  Future<BaseResponse<StudentClassRoomsResponse>> getClassrooms() {
    return _studentCoursesRemoteSource.getClassrooms();
  }

  @override
  Future<BaseResponse<SuccessResponse>> getTrackingPingStatus() {
    return _studentCoursesRemoteSource.getTrackingPingStatus();
  }

  @override
  Future<BaseResponse<StudentProgressResponse>> postStudentProgress(
      {required int classroomId,
      required int lessonId,
      required int score,
      dynamic data}) {
    return _studentCoursesRemoteSource.postStudentProgress(
      lessonId: lessonId,
      classroomId: classroomId,
      score: score,
      data: data,
    );
  }

  @override
  Future<CourseTemplate> getClassroomTemplate({required String url}) {
    return _studentCoursesRemoteSource.getClassroomTemplate(url: url);
  }

  @override
  Future<CourseTemplate> getClassroomTemplateFromCache(
      {required String url}) async {
    File file = await cacheCourseTemplateUrl(url: url);
    return _studentCoursesRemoteSource.getClassroomTemplateFromFile(file: file);
  }

  Future<File> cacheCourseTemplateUrl({required String url}) async {
    String jsonKey = basenameWithoutExtension(url);
    File courseTemplateFile = await CacheManager(
      Config(
        jsonKey,
        stalePeriod: const Duration(days: 30),
        maxNrOfCacheObjects: 200,
        repo: JsonCacheInfoRepository(databaseName: jsonKey),
        fileService: HttpFileService(),
      ),
    ).getSingleFile(url);

<<<<<<< HEAD
    if (kDebugMode) {
      print('Course Template Json Cached $url');
    }
    if (kDebugMode) {
      print('Json Cached Filename $jsonKey');
    }
=======
>>>>>>> review

    return courseTemplateFile;
  }
}
