import 'dart:io';

import '/app/network/exceptions/api_exception.dart';

class NotFoundException extends ApiException {
  NotFoundException(String message, String status, Map<String, dynamic>? errors)
      : super(
            httpCode: HttpStatus.notFound,
            status: status,
            message: message,
            errors: errors);
}
