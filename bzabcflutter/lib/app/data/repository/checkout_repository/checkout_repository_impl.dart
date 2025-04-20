import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/repository/checkout_repository/checkout_repository.dart';

import 'package:get/get.dart';

class CheckoutRepositoryImpl implements CheckoutRepository {
  final CheckoutRepository _historyRemoteSource =
      Get.find(tag: (CheckoutRepository).toString());

  @override
  Future<BaseResponse<StudentHistoryResponse>>
      getStudentLoginHistoryInClassroom(
          String dateFrom, String period, int offSet) {
    return _historyRemoteSource.getStudentLoginHistoryInClassroom(
        dateFrom, period, offSet);
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> getStudentLoginHistoryInSchool(
      String dateFrom, String period, int offSet) {
    return _historyRemoteSource.getStudentLoginHistoryInSchool(
        dateFrom, period, offSet);
  }
}
