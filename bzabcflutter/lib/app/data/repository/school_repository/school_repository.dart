import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/homerooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/online_students.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teachers_response.dart';

abstract class SchoolRepository {
  // Get school details (for admins only)
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolDetailsA(int schoolId);

  // Get schools list (for admins only)
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolsListA();

  // Get school homerooms (Not for student / Working for Parents, Teacher) WORKING
  Future<BaseResponse<HomeroomsResponse>> getSchoolsHomerooms();

  // Get school classrooms (Not for student / Working for Parents, Teacher) WORKING
  Future<BaseResponse<ClassroomsResponse>> getSchoolsClassrooms();

  // Get school teachers (Not for student / working for Parents, Teacher) WORKING
  Future<BaseResponse<TeachersResponse>> getSchoolTeachers();

  // Get school students (not for student,parents / Working for Teacher ) WORKING
  Future<BaseResponse<StudentResponse>> getSchoolStudents();

  // Get number of online students (not for student / Working for Teacher ) WORKING
  Future<BaseResponse<OnlineStudentsResponse>> getOnlineStudents();
}
