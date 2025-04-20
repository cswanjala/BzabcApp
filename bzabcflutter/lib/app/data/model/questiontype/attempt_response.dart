class AttemptResponse {
  AttemptResponse({
    this.attDate,
    this.attNext,
    this.attemptNo,
  });

  DateTime? attDate;
  dynamic attNext;
  int? attemptNo;

  AttemptResponse.fromJson(Map<String, dynamic> json) {
    attDate = json['att_date'];
    attNext = json['att_next'];
    attemptNo = json['attempt_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['att_date'] = attDate;
    data['att_next'] = attNext;
    data['attempt_no'] = attemptNo;
    return data;
  }
}
