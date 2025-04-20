import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_list_students_report_response.dart';
import 'package:bzabcflutter/app/data/remote/teachers_remote_data_source/teachers_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/teachers_repository/teachers_repository.dart';
import 'package:get/get.dart';

class TeachersRepositoryImpl implements TeachersRepository {
  final TeachersRemoteDataSource _teachersRemoteSource =
      Get.find(tag: (TeachersRemoteDataSource).toString());

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getKTeacherDataById() {
    return _teachersRemoteSource.getKTeacherDataById();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getTeacherslist() {
    return _teachersRemoteSource.getTeacherslist();
  }

  @override
  Future<BaseResponse<TeacherListStudentsReportResponse>>
      getTeacherStudentReportList() {
    return _teachersRemoteSource.getTeacherStudentReportList();
  }
}
