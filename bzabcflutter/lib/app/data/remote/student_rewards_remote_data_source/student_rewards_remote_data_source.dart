import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/rewards_details_response.dart';

abstract class StudentRewardsRemoteDataSource {
  Future<BaseResponse<RewardsDetailsResponse>> getCurrentRewardsDetailsByUserID(
      int iD);
  Future<BaseResponse<void>> addRewards(int userid, int studentid, int amount,
      int detailsgold, int detailssilver, int detailscopper);
}
