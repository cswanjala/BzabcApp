import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parents_list_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/remote/parents_remote_data_source/parents_rewards_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/parents_repository/parents_repository.dart';
import 'package:get/get.dart';

class ParentsRepositoryImpl implements ParentsRepository {
  final ParentsRemoteDataSource _parentsRemoteSource =
      Get.find(tag: (ParentsRemoteDataSource).toString());

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getParentsDataByID() {
    return _parentsRemoteSource.getParentsDataByID();
  }

  @override
  Future<BaseResponse<ParentsListResponse>> getParentslist() {
    return _parentsRemoteSource.getParentslist();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getStudentsByParentsID() {
    return _parentsRemoteSource.getStudentsByParentsID();
  }
}
