import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/courses/course_response.dart';
import 'package:bzabcflutter/app/data/remote/courses_remote_data_source/courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/courses_repository/courses_repository.dart';

import 'package:get/get.dart';

class CoursesRepositoryImpl implements CoursesRepository {
  final CoursesRemoteDataSource _coursesRemoteSource =
      Get.find(tag: (CoursesRemoteDataSource).toString());

  @override
  Future<BaseResponse<CoursesResponse>> getActiveCourses() {
    return _coursesRemoteSource.getActiveCourses();
  }

  @override
  Future<BaseResponse<CoursesResponse>> getDemoCourses() {
    return _coursesRemoteSource.getActiveCourses();
  }
}
