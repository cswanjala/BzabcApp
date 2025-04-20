import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/survey_remote_data_source/survey_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/survey_repository/survey_repository.dart';
import 'package:get/get.dart';

class SurveyRepositoryImpl implements SurveyRepository {
  final SurveyRemoteDataSource _surveyRemoteSource =
      Get.find(tag: (SurveyRemoteDataSource).toString());

  @override
  Future<bool> addAnswersToSurvey(
      int surveyId,
      int studentId,
      int answerFirstQuestionId,
      String answerFirstScore,
      answerFirstNotes,
      answerSecondQuestionId,
      answerSecondScore) {
    return _surveyRemoteSource.addAnswersToSurvey(
        surveyId,
        studentId,
        answerFirstQuestionId,
        answerFirstScore,
        answerFirstNotes,
        answerSecondQuestionId,
        answerSecondScore);
  }

  @override
  Future<bool> assignTeacherToSurvey(int surveyId) {
    return _surveyRemoteSource.assignTeacherToSurvey(surveyId);
  }

  @override
  Future<BaseResponse<TokenResponse>> assignTeachers(
      String newPassword, String wPasswordConfirmation, String oldPassword) {
    return _surveyRemoteSource.assignTeachers(
        newPassword, wPasswordConfirmation, oldPassword);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> createSurvey(
      String title, String description, questions1, questions2) {
    return _surveyRemoteSource.createSurvey(
        title, description, questions1, questions2);
  }

  @override
  Future<BaseResponse<UserAddressResponse>> getAssignedSurveys(
      String period, String dateFrom, int offset) {
    return _surveyRemoteSource.getAssignedSurveys(period, dateFrom, offset);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getSurveyDetails(int surveyId) {
    return _surveyRemoteSource.getSurveyDetails(surveyId);
  }

  @override
  Future<BaseResponse<Data>> getSurveyResult(int surveyId) {
    return _surveyRemoteSource.getSurveyResult(surveyId);
  }

  @override
  Future<bool> getSurveyResultDetails(int surveyId) {
    return _surveyRemoteSource.getSurveyResultDetails(surveyId);
  }

  @override
  Future<BaseResponse<UserResponse>> getSurveys(
      String period, String dateFrom, int offset) {
    return _surveyRemoteSource.getSurveys(period, dateFrom, offset);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> updateSurvey(
      int id, String title, String description, questions1, questions2) {
    return _surveyRemoteSource.updateSurvey(
        id, title, description, questions1, questions2);
  }
}
