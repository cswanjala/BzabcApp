import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/assigned_students_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';

abstract class HomeroomRemoteDataSource {
  Future<BaseResponse<CurrentSchoolResponse>> getHomeroom();
  Future<BaseResponse<CurrentSchoolResponse>> getHomeroomById(
      {required int id});
  Future<BaseResponse<AssignedStudentsResponse>>
      getAssignedStudentsByHomeroomId({required int id});
  Future<BaseResponse<CurrentSchoolResponse>> getMoveHomeroomToArchive(
      {required int id});
  Future<BaseResponse<CurrentSchoolResponse>> createHomeroom(
      {required String name,
      required String startDate,
      required String endDate,
      required String enrollmentStartDate,
      required String enrollmentEndDate,
      required int teacherId});
  Future<BaseResponse<CurrentSchoolResponse>> updateHomeroomById(
      {required int iD,
      required String name,
      required String startDate,
      required String endDate,
      required String enrollmentStartDate,
      required String enrollmentEndDate,
      required int teacherId});
  Future<bool> homeroomAutoGuideId(
      {required int iD, required List<int> studentIds});
  Future<BaseResponse<CurrentSchoolResponse>> deleteHomeroom({required int iD});
}
