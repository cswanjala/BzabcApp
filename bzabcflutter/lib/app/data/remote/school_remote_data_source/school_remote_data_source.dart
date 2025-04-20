import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/homerooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/online_students.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teachers_response.dart';

abstract class SchoolRemoteDataSource {
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolDetailsA(int schoolId);

  Future<BaseResponse<CurrentSchoolResponse>> getSchoolsListA();

  Future<BaseResponse<HomeroomsResponse>> getSchoolsHomerooms();

  Future<BaseResponse<ClassroomsResponse>> getSchoolsClassrooms();

  Future<BaseResponse<TeachersResponse>> getSchoolTeachers();

  Future<BaseResponse<StudentResponse>> getSchoolStudents();

  Future<BaseResponse<OnlineStudentsResponse>> getOnlineStudents();
}
