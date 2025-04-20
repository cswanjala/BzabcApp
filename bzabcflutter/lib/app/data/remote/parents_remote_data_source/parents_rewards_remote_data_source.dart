import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parents_list_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';

abstract class ParentsRemoteDataSource {
  Future<BaseResponse<ParentsListResponse>> getParentslist();
  Future<BaseResponse<CurrentSchoolResponse>> getParentsDataByID();
  Future<BaseResponse<CurrentSchoolResponse>> getStudentsByParentsID();
}
