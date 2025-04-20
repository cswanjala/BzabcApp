class BzBackendException implements Exception {
  final dynamic httpResult;

  BzBackendException(this.httpResult);
}
