import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_progress_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';

abstract class StudentCoursesRepository {
  // Get Student Classrooms
  Future<BaseResponse<StudentClassRoomsResponse>> getClassrooms();
  Future<CourseTemplate> getClassroomTemplate({required String url});

  Future<CourseTemplate> getClassroomTemplateFromCache({required String url});

  // Get Tracking ping status
  Future<BaseResponse<SuccessResponse>> getTrackingPingStatus();

  // Post student progress
  Future<BaseResponse<StudentProgressResponse>> postStudentProgress({
    required int classroomId,
    required int lessonId,
    required int score,
    dynamic data,
  });

  // Returns classroom statistics

  Future<BaseResponse<StudentClassroomReportsResponse>> getClassroomReports({
    required int id,
  });
}
