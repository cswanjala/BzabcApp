import 'package:dio/dio.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';

import '/app/network/dio_provider.dart';
import '/app/network/error_handlers.dart';
import '/app/network/exceptions/base_exception.dart';
import '/flavors/build_config.dart';

abstract class BaseRemoteSource {
  Dio get dioClient => DioProvider.dioWithHeaderToken;

  final logger = BuildConfig.instance.config.logger;

  /// Backend Strings
  static const base = 'https://api.gravitybrain.com';

  /// authorization
  static const auth = '1.0/session'; // POST
  static const studentLoginBaseRemote = '1.0/auth/student-login'; // POST

  /// profile and information
  static const user = '1.0/user'; // GET
  static const studentsMy = '1.0/students/my'; // GET
  static const addresses = '1.0/user/addresses'; // GET

  /// Messaging
  static const messagesUnread = '1.0/messages/unread';

  static const apiUriLogin =
      'https://schools.gravitybrain.com/api/classrooms';
  static const apiUriReport = 'https://schools.gravitybrain.com/api/reports';
  static const apiUriProgress =
      'https://schools.gravitybrain.com/api/progress';

  static url(String uri) => "$base/$uri";

  Future<Response<T>> callApiWithErrorParser<T>(Future<Response<T>> api) async {
    try {
      Response<T> response = await api;
      if (response.statusCode == HttpStatus.ok ||
          (response.data as Map<String, dynamic>)['code'] == HttpStatus.ok) {
        return response;
      } else if (response.statusCode != HttpStatus.ok ||
          (response.data as Map<String, dynamic>)['code'] != HttpStatus.ok) {
        // return Response(data: response.data, requestOptions: response.requestOptions, statusCode: response.statusCode, headers: response.headers, statusMessage: response.statusMessage);
        return response;
      }

      return response;
    } on DioException catch (dioError) {
      Exception exception = handleDioError(dioError);
      // logger.e(
      //     "Throwing error from repository: >>>>>>> $exception : ${(exception as BaseException).message}");
      throw exception;
    } catch (error) {
      if (error is BaseException) {
        rethrow;
      }

      throw handleError("$error");
    }
  }
}
