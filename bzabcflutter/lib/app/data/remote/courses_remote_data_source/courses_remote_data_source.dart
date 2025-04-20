import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/courses/course_response.dart';

abstract class CoursesRemoteDataSource {
  // Get Student Classrooms
  Future<BaseResponse<CoursesResponse>> getActiveCourses();

  // Get Tracking ping status
  Future<BaseResponse<CoursesResponse>> getDemoCourses();
}
