import 'package:bzabcflutter/app/core/model/base_response.dart';

class AssignedStudentsResponse extends Data {
  AssignedStudentsResponse({
    required this.data,
  });
  late final List<AssignedStudentResponse> data;

  factory AssignedStudentsResponse.fromJson(Map<String, dynamic> json) =>
      AssignedStudentsResponse(
        data: (json['data'] as List<dynamic>)
            .map((e) =>
                AssignedStudentResponse.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  @override
  fromJson(Map<String, dynamic> json) =>
      AssignedStudentsResponse.fromJson(json);

  @override
  toJson() => <String, dynamic>{
        'data': data,
      };
}

class AssignedStudentResponse {
  AssignedStudentResponse({
    required this.id,
    required this.username,
    required this.name,
    required this.avatar,
    required this.avatarSmall,
    required this.autoguide,
  });
  late final int id;
  late final String username;
  late final String name;
  late final String avatar;
  late final String avatarSmall;
  late final int autoguide;

  factory AssignedStudentResponse.fromJson(Map<String, dynamic> json) =>
      AssignedStudentResponse(
        id: json['id'] as int,
        username: json['username'] as String,
        name: json['name'] as String,
        avatar: json['avatar'] as String,
        avatarSmall: json['avatarSmall'] as String,
        autoguide: json['autoguide'].runtimeType == bool
            ? (json['autoguide'] as bool)
                ? 1
                : 0
            : json['autoguide'] as int,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'username': username,
        'name': name,
        'avatar': avatar,
        'avatarSmall': avatarSmall,
        'autoguide': autoguide,
      };
}
