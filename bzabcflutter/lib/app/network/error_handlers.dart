import 'dart:async';
import 'dart:io';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/network/exceptions/network_exception.dart';
import 'package:dio/dio.dart';
import '/app/network/exceptions/api_exception.dart';
import '/app/network/exceptions/app_exception.dart';
import '/app/network/exceptions/not_found_exception.dart';
import '/app/network/exceptions/service_unavailable_exception.dart';

Exception handleError(String error) {
  // logger.e("Generic exception: $error.toString()");

  return AppException(message: error);
}

Exception handleDioError(DioException dioError) {
  switch (dioError.type) {
    case DioExceptionType.cancel:
      return AppException(message: "Request to API server was cancelled");
    case DioExceptionType.connectionTimeout:
      return AppException(message: "Connection timeout with API server");
    case DioExceptionType.unknown:
      return NetworkException("There is no internet connection");
    case DioExceptionType.receiveTimeout:
      return TimeoutException("Receive timeout in connection with API server");
    case DioExceptionType.sendTimeout:
      return TimeoutException("Send timeout in connection with API server");
    case DioExceptionType.badResponse:
      return _parseDioErrorResponse(dioError);
    case DioExceptionType.badCertificate:
      return _parseDioErrorResponse(dioError);
    case DioExceptionType.connectionError:
      return AppException(message: "Connection Error with API server");
  }
}

class ResponseMessage {
  // API status codes
  // API response codes
  static const String success = AppStrings.success; // success with data
  static const String noContent =
      AppStrings.noContent; // success with no content
  static const String badRequest =
      AppStrings.badRequestError; // failure, api rejected our request
  static const String forbdden =
      AppStrings.forbiddenError; // failure,  api rejected our request
  static const String unauthorised =
      AppStrings.unauthorizedError; // failure, user is not authorised
  static const String notFound = AppStrings
      .notFoundError; // failure, API url is not correct and not found in api side.
  static const String internalServerError =
      AppStrings.internalServerError; // failure, a crash happened in API side.

  // local responses codes
  static const String defaultResponseCode =
      AppStrings.defaultError; // unknown error happened
  static const String connectTimeout =
      AppStrings.timeoutError; // issue in connectivity
  static const String cancel =
      AppStrings.defaultError; // API request was cancelled
  static const String receiveTimeout =
      AppStrings.timeoutError; //  issue in connectivity
  static const String sendTimeout =
      AppStrings.timeoutError; //  issue in connectivity
  static const String cacheError = AppStrings
      .defaultError; //  issue in getting data from local data source (cache)
  static const String noInternetConnetion =
      AppStrings.noInternetError; // issue in connectivity
}

<<<<<<< HEAD
Exception _parseDioErrorResponse(DioError dioError) {
=======
Exception _parseDioErrorResponse(DioException dioError) {
>>>>>>> review

  int statusCode = dioError.response?.statusCode ?? -1;
  String? status;
  String? serverMessage;
  Map<String, dynamic>? errors;

  try {
    if (statusCode == -1 || statusCode == HttpStatus.ok) {
      statusCode = dioError.response?.data["statusCode"];
    }
    status = dioError.response?.data["error"];
    if (dioError.response?.data['errors'] != null &&
        dioError.response?.data['errors'] != "" &&
        dioError.response?.data['errors'].isNotEmpty) {
<<<<<<< HEAD
      // ignore: prefer_typing_uninitialized_variables
      var err;
      
=======
      dynamic err;
      // if (Map<String, Map<String, dynamic>>.from(
      //         dioError.response?.data["errors"])
      //     .isNotEmpty) {
      //   err = Map<String, Map<String, dynamic>>.from(
      //       dioError.response?.data["errors"]);
      // }
>>>>>>> review
      if (Map<String, dynamic>.from(dioError.response?.data["errors"])
          .isNotEmpty) {
        err = Map<String, dynamic>.from(dioError.response?.data["errors"]);
      }

      errors = err;
    }

    serverMessage = dioError.response?.data["message"];
  } catch (e) {
    // logger.i("$e");
    serverMessage = "Something went wrong. Please try again later.";
  }

  switch (statusCode) {
    case HttpStatus.serviceUnavailable:
      return ServiceUnavailableException("Service Temporarily Unavailable");
    case HttpStatus.notFound:
      return NotFoundException(
          serverMessage ?? "", status ?? "", errors ?? const {});
    case HttpStatus.unprocessableEntity:
      return ApiException(
          httpCode: statusCode,
          status: status ?? "",
          message: serverMessage ?? "",
          errors: errors);
    default:
      return ApiException(
          httpCode: statusCode,
          status: status ?? "",
          message: serverMessage ?? "",
          errors: errors);
  }
}
