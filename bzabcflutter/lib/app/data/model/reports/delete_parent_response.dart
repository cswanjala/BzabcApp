import 'package:bzabcflutter/app/core/model/base_response.dart';

class DeleteParentResponse extends Data {
  late final int deleted;

  DeleteParentResponse({
    required this.deleted,
  });
  @override
  Map<String, dynamic> toJson() => {'deleted': deleted};

  factory DeleteParentResponse.fromJson(Map<String, dynamic> json) =>
      DeleteParentResponse(deleted: json['deleted']);

  @override
  fromJson(Map<String, dynamic> json) => DeleteParentResponse.fromJson(json);
}
