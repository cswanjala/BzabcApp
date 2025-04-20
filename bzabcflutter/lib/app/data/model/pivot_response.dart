class PivotResponse {
  PivotResponse({
    required this.userId,
    required this.schoolId,
  });
  late final int userId;
  late final int schoolId;

  PivotResponse.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    schoolId = json['schoolId'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['userId'] = userId;
    _data['schoolId'] = schoolId;
    return _data;
  }
}
