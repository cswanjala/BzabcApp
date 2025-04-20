import 'package:bzabcflutter/app/core/base/base_remote_source.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/rewards_details_response.dart';
import 'package:bzabcflutter/app/data/remote/student_rewards_remote_data_source/student_rewards_remote_data_source.dart';

import '/app/network/dio_provider.dart';

class StudentRewardsRemoteDataSourceImpl extends BaseRemoteSource
    implements StudentRewardsRemoteDataSource {
  // Get school details (for admins only)
  Future<BaseResponse<CurrentSchoolResponse>> getSchoolDetailsA(int schoolId) {
    var endpoint = "${DioProvider.baseUrl}/school?schoolId=1";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<void>> addRewards(int userid, int studentid, int amount,
      int detailsgold, int detailssilver, int detailscopper) {
    var endpoint = "${DioProvider.baseUrl}/school?schoolId=1";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<RewardsDetailsResponse>> getCurrentRewardsDetailsByUserID(
<<<<<<< HEAD
      int id) {
    var endpoint = "${DioProvider.baseUrl}/student-rewards/$id";
=======
      int Id) {
    var endpoint = "${DioProvider.baseUrl}/student-rewards/$Id";
>>>>>>> review
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<RewardsDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
