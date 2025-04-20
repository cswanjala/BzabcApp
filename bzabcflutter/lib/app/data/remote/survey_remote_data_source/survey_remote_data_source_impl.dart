import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/survey_remote_data_source/survey_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import '/app/core/base/base_remote_source.dart';

class SurveyRemoteDataSourceImpl extends BaseRemoteSource
    implements SurveyRemoteDataSource {
  @override
  Future<bool> addAnswersToSurvey(
      int surveyId,
      int studentId,
      int answerFirstQuestionId,
      String answerFirstScore,
      answerFirstNotes,
      answerSecondQuestionId,
      answerSecondScore) {
    var endpoint = "${DioProvider.baseUrl}/surveys/add-answers";
    var dioCall = dioClient.post(endpoint, data: {
      "surveyId": surveyId,
      "studentId": studentId,
      "answers": 'answers',

      /// it must be the type of the List or Array
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> assignTeacherToSurvey(int surveyId) {
    var endpoint = "${DioProvider.baseUrl}/surveys/assign-teachers/$surveyId";
    var dioCall = dioClient.post(endpoint, data: {
      "studentId": surveyId,

      ///Need to replace with the teachers ID
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TokenResponse>> assignTeachers(
<<<<<<< HEAD
      String newPassword, String wPasswordConfirmation, String oldPassword) {
    // 
=======
      String newPassword, String wPassword_confirmation, String oldPassword) {
    // : implement assignTeachers
>>>>>>> review
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> createSurvey(
      String title, String description, questions1, questions2) {
    var endpoint = "${DioProvider.baseUrl}/surveys/create";
    var dioCall = dioClient.post(endpoint, data: {
      "title": title,
      "description": description,
      "questions": questions1

      ///The Question must be Comming in the Array or List
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserAddressResponse>> getAssignedSurveys(
      String period, String dateFrom, int offset) {
    var endpoint = "${DioProvider.baseUrl}/surveys/assigned";

    var dioCall = dioClient.post(endpoint,
        data: {"period": period, "date-from": dateFrom, "offset": offset});

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UserAddressResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getSurveyDetails(int surveyId) {
    var endpoint = "${DioProvider.baseUrl}/surveys/detail/$surveyId";

    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<Data>> getSurveyResult(int surveyId) {
    var endpoint = "${DioProvider.baseUrl}/surveys/results/$surveyId";

    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall)
          .then((response) => BaseResponse<Data>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> getSurveyResultDetails(int surveyId) {
    var endpoint = "${DioProvider.baseUrl}/surveys/results-details/$surveyId";

    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UserResponse>> getSurveys(
      String period, String dateFrom, int offset) {
    var endpoint = "${DioProvider.baseUrl}/surveys";

    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<UserResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> updateSurvey(
      int id, String title, String description, questions1, questions2) {
    var endpoint = "${DioProvider.baseUrl}/surveys/update/$id";

    var dioCall = dioClient.post(endpoint, data: {
      "id": id,
      "title": title,
      "description": description,
      "questions": questions2,

      ///This Must be in Form of the Array or List
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
