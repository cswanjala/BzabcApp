import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/assigned_students_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/remote/homeroom_remote_data_source/homeroom_remote_data_source.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import '/app/core/base/base_remote_source.dart';

class HomeroomRemoteDataSourceImpl extends BaseRemoteSource
    implements HomeroomRemoteDataSource {
  @override
  Future<BaseResponse<CurrentSchoolResponse>> createHomeroom(
      {required String name,
      required String startDate,
      required String endDate,
      required String enrollmentStartDate,
      required String enrollmentEndDate,
      required int teacherId}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom";
    var dioCall = dioClient.post(endpoint, data: {
      "name": name,
      "startDate": startDate,
      "endDate": endDate,
      "enrollmentStartDate": enrollmentStartDate,
      "enrollmentEndDate": enrollmentEndDate,
      "teacherId": teacherId
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> deleteHomeroom(
<<<<<<< HEAD
      {required int iD}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom/$iD";
=======
      {required int Id}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom/$Id";
>>>>>>> review
    var dioCall = dioClient.delete(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<AssignedStudentsResponse>>
      getAssignedStudentsByHomeroomId({required int id}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom/students/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<AssignedStudentsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getHomeroom() {
    var endpoint = "${DioProvider.baseUrl}/homeroom";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getHomeroomById(
      {required int id}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getMoveHomeroomToArchive(
      {required int id}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom/archive/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> homeroomAutoGuideId(
<<<<<<< HEAD
      {required int iD, required List<int> studentIds}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom/auto-guide/$iD";
=======
      {required int Id, required List<int> studentIds}) {
    var endpoint = "${DioProvider.baseUrl}/homeroom/auto-guide/$Id";
>>>>>>> review
    var dioCall = dioClient.put(endpoint, data: {'studentIDs': studentIds});

    try {
      return callApiWithErrorParser(dioCall).then((response) => true);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> updateHomeroomById(
      {required int iD,
      required String name,
      required String startDate,
      required String endDate,
      required String enrollmentStartDate,
      required String enrollmentEndDate,
      required int teacherId}) {
<<<<<<< HEAD
    // 
    var endpoint = "${DioProvider.baseUrl}/homeroom/$iD";
=======
    // : implement updateHomeroomById
    var endpoint = "${DioProvider.baseUrl}/homeroom/$Id";
>>>>>>> review
    var dioCall = dioClient.put(endpoint, data: {
      'name': name,
      'startDate': startDate,
      'endDate': endDate,
      'enrollmentStartDate': enrollmentStartDate,
      'enrollmentEndDate': enrollmentEndDate,
      'teacherId': teacherId
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<CurrentSchoolResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
