import '/app/network/exceptions/app_exception.dart';

abstract class BaseApiException extends AppException {
  final int httpCode;
  final String status;
  final Map<String, dynamic>? errors;

  BaseApiException(
      {this.httpCode = -1, this.status = "", super.message, this.errors});
}
