import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classroom_details_response.dart';

abstract class ClassroomRemoteDataSource {
  // Get classrooms
  Future<BaseResponse<ClassroomDetailsResponse>> getClassrooms();

  Future<BaseResponse<ClassroomDetailsResponse>> createClassroom(
    String crmName,
    String crmStartDate,
    String crmEndDate,
    String crmEnrollmentStartDate,
    String crmEnrollmentEndDate,
    int crmCourse,
  );

  Future<BaseResponse<ClassroomDetailsResponse>> assignClassroomCourseCredit(
      int creditId, int studentId);

  Future<BaseResponse<ClassroomDetailsResponse>> classroomScheduleLesson(
      String classroomId, String lessonId, String attDate);

  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdateSchedule(
      int classroomId,
      String scheduleType,
      String days,
      String weeks,
      String startDate,
      String endDate);

  Future<BaseResponse<ClassroomDetailsResponse>> classroomResetSchedule(
      int classroomId);

  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdate(
    int classroomId,
    String crmName,
    String crmStartDate,
    String crmEndDate,
    String crmEnrollmentStartDate,
    String crmEnrollmentEndDate,
    String crmCourse,
  );

  Future<BaseResponse<ClassroomDetailsResponse>> classroomDelete(
      int classroomId);

  Future<BaseResponse<ClassroomDetailsResponse>> classroomDetails(
      int classroomId);
}
