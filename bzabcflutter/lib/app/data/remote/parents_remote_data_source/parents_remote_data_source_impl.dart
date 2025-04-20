import 'package:bzabcflutter/app/core/base/base_remote_source.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parents_list_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/remote/parents_remote_data_source/parents_rewards_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';

class ParentsRemoteDataSourceImpl extends BaseRemoteSource
    implements ParentsRemoteDataSource {
  @override
  Future<BaseResponse<CurrentSchoolResponse>> getParentsDataByID() {
    var endpoint = "${DioProvider.baseUrl}/parents/[id]";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ParentsListResponse>> getParentslist() {
    var endpoint = "${DioProvider.baseUrl}/parents";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ParentsListResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getStudentsByParentsID() {
    var endpoint = "${DioProvider.baseUrl}/parents/students/${"id"}";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
