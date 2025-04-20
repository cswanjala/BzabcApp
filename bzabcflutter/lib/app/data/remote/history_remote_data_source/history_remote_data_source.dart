import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';

abstract class HistoryRemoteDataSource {
  Future<BaseResponse<StudentHistoryResponse>> getStudentLoginHistoryInSchool(
      String dateFrom, String period, int offSet);
  Future<BaseResponse<StudentHistoryResponse>>
      getStudentLoginHistoryInClassroom(
          String dateFrom, String period, int offSet);
}
