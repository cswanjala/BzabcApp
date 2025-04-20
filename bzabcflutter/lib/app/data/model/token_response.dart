import 'package:bzabcflutter/app/core/model/base_response.dart';

class TokenResponse extends Data {
  String? type;
  String? token;
  int? expiresIn;
  int? expiresAt;
  String? refreshToken;
  String? returnToken;

  TokenResponse(
      {this.type,
      this.token,
      this.expiresIn,
      this.expiresAt,
      this.refreshToken,
      this.returnToken});

  TokenResponse.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    token = json['token'];
    expiresIn = json['expiresIn'];
    expiresAt = json['expiresAt'];
    refreshToken = json['refreshToken'];
    returnToken = json['returnToken'] as String?;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['token'] = token;
    data['expiresIn'] = expiresIn;
    data['expiresAt'] = expiresAt;
    data['refreshToken'] = refreshToken;
    data['returnToken'] = returnToken;
    return data;
  }

  @override
  fromJson(Map<String, dynamic> json) {
    type = json['type'];
    token = json['token'];
    expiresIn = json['expiresIn'];
    expiresAt = json['expiresAt'];
    refreshToken = json['refreshToken'];
    returnToken = json['returnToken'] as String?;
  }
}
