import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classroom_details_response.dart';

abstract class ClassroomsRepository {
  // Get classrooms (WORKING for Teachers)
  Future<BaseResponse<ClassroomDetailsResponse>> getClassrooms();

  // Create classroom (not for Teachers,parent,student)
  Future<BaseResponse<ClassroomDetailsResponse>> createClassroom(
    String crmName,
    String crmStartDate,
    String crmEndDate,
    String crmEnrollmentStartDate,
    String crmEnrollmentEndDate,
    int crmCourse,
  );

  // Assign bought course credit to the student (not for Teachers,parent,student)
  Future<BaseResponse<ClassroomDetailsResponse>> assignClassroomCourseCredit(
      int creditId, int studentId);

  // Set lesson start time (not for Teachers,parent,student)
  Future<BaseResponse<ClassroomDetailsResponse>> classroomScheduleLesson(
      String classroomId, String lessonId, String attDate);

  // Update schedule by classroom ID (not for Teachers,parent,student)
  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdateSchedule(
      int classroomId,
      String scheduleType,
      String days,
      String weeks,
      String startDate,
      String endDate);

  // Reset schedule by classroom ID
  Future<BaseResponse<ClassroomDetailsResponse>> classroomResetSchedule(
      int classroomId);

  // Update classroom
  Future<BaseResponse<ClassroomDetailsResponse>> classroomUpdate(
    int classroomId,
    String crmName,
    String crmStartDate,
    String crmEndDate,
    String crmEnrollmentStartDate,
    String crmEnrollmentEndDate,
    String crmCourse,
  );

  // Delete classroom
  Future<BaseResponse<ClassroomDetailsResponse>> classroomDelete(
      int classroomId);

  // Get classroom details
  Future<BaseResponse<ClassroomDetailsResponse>> classroomDetails(
      int classroomId);
}
