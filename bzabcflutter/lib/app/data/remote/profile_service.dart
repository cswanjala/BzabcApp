/// profile_service.dart
///
/// ProfileService manages all user data. This includes:
/// User name, avatar, and personal info
/// User class and course memberships
///
library;

// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/data/remote/bzapi.dart';
import 'package:bzabcflutter/app/data/remote/bzbackend_exception/bzbackend_service.dart';
import 'package:get/get.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';

class ProfileService extends GetxService {
  /// NOTE: user profiles have a "login" (username), a numeric userID, and a Full Name
  String? userLogin;
  String? userName;
  String? userId;
  String? userPass;
  String? userAvatar;
  ClassroomBundleSpec bundleSpec = ClassroomBundleSpec();

  /// The user's classroom memberships, we're considering to be profile data.
  /// Reason: it comes in a single JSON block from server, so it's easiest to handle
  /// all at once like this.  Change this in future only with good reason.
  final List<Classroom> _classrooms = [];

  ///
  UserProfile? currentProfile;

  Future<ProfileService> init() async {
    return this;
  }

<<<<<<< HEAD
  ///
=======
  ///  : this gonna have to go
>>>>>>> review
  List get classrooms => _classrooms;

  signOn(String userlogin, String password) async {
    BzBackendService backendService = Get.find();

    try {
      /// First, get the bearer token.
      ///
      await backendService.authorize(userlogin, password);

      /// Get user information: call "my"

      /// Get class/course information :

    // ignore: empty_catches
    } on BzBackendException {}
  }

<<<<<<< HEAD
=======
  /*
  /// : I don't like this name, "doLogin"
  doLogin(String userlogin, String password, bool remember) async {
    BzBackendService backendService = Get.find();
    AssetCache assetCache = Get.find();
>>>>>>> review

  static const String jsonkeyError = 'Error';
  static const String jsonkeyUserid = 'user_id';
  static const String jsonkeyUsername = 'user_name';
  static const String jsonkeyAvatar = 'user_avatar';
  static const String jsonkeyClassrooms = 'classrooms';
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
