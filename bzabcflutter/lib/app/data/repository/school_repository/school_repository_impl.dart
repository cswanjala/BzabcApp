import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/homerooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/online_students.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teachers_response.dart';

import 'package:bzabcflutter/app/data/remote/school_remote_data_source/school_remote_data_source.dart';

import 'package:bzabcflutter/app/data/repository/school_repository/school_repository.dart';

import 'package:get/get.dart';

class SchoolRepositoryImpl implements SchoolRepository {
  final SchoolRemoteDataSource _dataRemoteSource =
      Get.find(tag: (SchoolRemoteDataSource).toString());

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolDetailsA(int schoolId) {
    return _dataRemoteSource.getSchoolDetailsA(schoolId);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolsListA() {
    return _dataRemoteSource.getSchoolsListA();
  }

  @override
  Future<BaseResponse<HomeroomsResponse>> getSchoolsHomerooms() {
    return _dataRemoteSource.getSchoolsHomerooms();
  }

  @override
  Future<BaseResponse<ClassroomsResponse>> getSchoolsClassrooms() {
    return _dataRemoteSource.getSchoolsClassrooms();
  }

  @override
  Future<BaseResponse<TeachersResponse>> getSchoolTeachers() {
    return _dataRemoteSource.getSchoolTeachers();
  }

  @override
  Future<BaseResponse<StudentResponse>> getSchoolStudents() {
    return _dataRemoteSource.getSchoolStudents();
  }

  @override
  Future<BaseResponse<OnlineStudentsResponse>> getOnlineStudents() {
    return _dataRemoteSource.getOnlineStudents();
  }
}
