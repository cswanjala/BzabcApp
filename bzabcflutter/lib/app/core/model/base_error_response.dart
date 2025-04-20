class BaseErrorResponse {
  BaseErrorResponse({
    required this.error,
    required this.code,
    required this.message,
    required this.errors,
  });
  late final String error;
  late final int code;
  late final String message;
  late final Map<String, List<String>> errors;

  BaseErrorResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'] ?? "";
    code = json['code'] ?? 600;
    message = json['message'] ?? "";
    errors = json['errors'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['code'] = code;
    _data['message'] = message;
    _data['errors'] = errors;
    return _data;
  }
}
