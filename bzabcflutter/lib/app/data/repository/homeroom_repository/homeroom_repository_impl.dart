import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/assigned_students_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/remote/homeroom_remote_data_source/homeroom_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/homeroom_repository/homeroom_repository.dart';
import 'package:get/get.dart';

class HomeroomRepositoryImpl implements HomeroomRepository {
  final HomeroomRemoteDataSource _homeroomRemoteSource =
      Get.find(tag: (HomeroomRemoteDataSource).toString());

  @override
  Future<BaseResponse<CurrentSchoolResponse>> createHomeroom(
      {required String name,
      required String startDate,
      required String endDate,
      required String enrollmentStartDate,
      required String enrollmentEndDate,
      required int teacherId}) {
    return _homeroomRemoteSource.createHomeroom(
        name: name,
        startDate: startDate,
        endDate: endDate,
        enrollmentStartDate: enrollmentStartDate,
        enrollmentEndDate: enrollmentEndDate,
        teacherId: teacherId);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> deleteHomeroom(
      {required int iD}) {
    return _homeroomRemoteSource.deleteHomeroom(iD: iD);
  }

  @override
  Future<BaseResponse<AssignedStudentsResponse>>
      getAssignedStudentsByHomeroomId({required int id}) {
    return _homeroomRemoteSource.getAssignedStudentsByHomeroomId(id: id);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getHomeroom() {
    return _homeroomRemoteSource.getHomeroom();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getHomeroomById(
      {required int id}) {
    return _homeroomRemoteSource.getHomeroomById(id: id);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getMoveHomeroomToArchive(
      {required int id}) {
    return _homeroomRemoteSource.getMoveHomeroomToArchive(id: id);
  }

  @override
  Future<bool> homeroomAutoGuideId(
      {required int iD, required List<int> studentIds}) {
    return _homeroomRemoteSource.homeroomAutoGuideId(
        iD: iD, studentIds: studentIds);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> updateHomeroomById(
      {required int iD,
      required String name,
      required String startDate,
      required String endDate,
      required String enrollmentStartDate,
      required String enrollmentEndDate,
      required int teacherId}) {
    return _homeroomRemoteSource.updateHomeroomById(
        iD: iD,
        name: name,
        startDate: startDate,
        endDate: endDate,
        enrollmentStartDate: enrollmentStartDate,
        enrollmentEndDate: enrollmentEndDate,
        teacherId: teacherId);
  }
}
