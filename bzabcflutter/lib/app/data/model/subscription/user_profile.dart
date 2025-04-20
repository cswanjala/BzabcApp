import 'package:bzabcflutter/app/data/local/db/assetcache.dart';

class UserProfile {
  String userLogin;
  String userId;

  String? userName;
  String? userAvatarLarge;
  String? userAvatarSmall;

  String? authToken;
  String? refreshToken;
  DateTime? tokenExpiry;

  UserProfile(
    this.userId,
    this.userLogin, {
    this.userName,
    this.userAvatarLarge,
    this.userAvatarSmall,
    this.authToken,
    this.refreshToken,
    this.tokenExpiry,
  });

  Map<String, String> get authHeaders => {
        "Accept": "application/json",
        "Content-type": "application/x-www-form-urlencode",
      };

  Map<String, String> get apiHeaders => {
        "Accept": "application/json",
        "Authorization": "Bearer $authToken",
      };
}

class Classroom {
  String classroomId;
  String classroomName;
  String courseImage;
  String courseTemplate;

  String courseGMT;

  Classroom.fromJson(json)
      : classroomId = json['classroom_id'],
        classroomName = json['classroom_name'],
        courseTemplate = json['course_template_url'],
        courseImage = json['course_image'],
        courseGMT = json['GMT_timestamp'];
}

class ClassroomBundleSpec extends AssetBundleSpec {}
