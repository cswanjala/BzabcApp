import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_list_students_report_response.dart';

abstract class TeachersRepository {
  Future<BaseResponse<CurrentSchoolResponse>> getTeacherslist();
  Future<BaseResponse<CurrentSchoolResponse>> getKTeacherDataById();
  Future<BaseResponse<TeacherListStudentsReportResponse>>
      getTeacherStudentReportList();
}
