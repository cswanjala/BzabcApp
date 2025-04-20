import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/courses/course_response.dart';
import 'package:bzabcflutter/app/data/remote/courses_remote_data_source/courses_remote_data_source.dart';
import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class CoursesRemoteDataSourceImpl extends BaseRemoteSource
    implements CoursesRemoteDataSource {
  @override
  Future<BaseResponse<CoursesResponse>> getActiveCourses() {
    var endpoint = "${DioProvider.baseUrl}/courses";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<CoursesResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<CoursesResponse>> getDemoCourses() {
    var endpoint = "${DioProvider.baseUrl}/courses/demo";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<CoursesResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
