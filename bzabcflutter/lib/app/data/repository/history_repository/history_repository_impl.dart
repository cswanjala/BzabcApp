import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/remote/history_remote_data_source/history_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/history_repository/history_repository.dart';
import 'package:get/get.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryRemoteDataSource _historyRemoteSource =
      Get.find(tag: (HistoryRemoteDataSource).toString());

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
