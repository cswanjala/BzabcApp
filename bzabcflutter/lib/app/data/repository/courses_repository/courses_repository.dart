import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/courses/course_response.dart';

abstract class CoursesRepository {
  // Get all courses
  Future<BaseResponse<CoursesResponse>> getActiveCourses();

  // Get Active courses
  Future<BaseResponse<CoursesResponse>> getDemoCourses();
}
