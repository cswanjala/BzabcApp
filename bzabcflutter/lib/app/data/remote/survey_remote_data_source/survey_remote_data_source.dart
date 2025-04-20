import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

abstract class SurveyRemoteDataSource {
  Future<BaseResponse<UserResponse>> getSurveys(
      String period, String dateFrom, int offset);

  Future<BaseResponse<UserAddressResponse>> getAssignedSurveys(
      String period, String dateFrom, int offset);

  Future<BaseResponse<CurrentSchoolResponse>> getSurveyDetails(int surveyId);
  Future<BaseResponse<CurrentSchoolResponse>> createSurvey(
      String title, String description, var questions1, var questions2);
  Future<BaseResponse<CurrentSchoolResponse>> updateSurvey(
      int id, String title, String description, var questions1, var questions2);

  Future<BaseResponse<TokenResponse>> assignTeachers(
      String newPassword, String wPasswordConfirmation, String oldPassword);

  Future<bool> assignTeacherToSurvey(int surveyId);
  Future<bool> addAnswersToSurvey(
      int surveyId,
      int studentId,
      int answerFirstQuestionId,
      String answerFirstScore,
      answerFirstNotes,
      answerSecondQuestionId,
      answerSecondScore);

  Future<BaseResponse> getSurveyResult(int surveyId);
  Future<bool> getSurveyResultDetails(int surveyId);
}
