// ignore_for_file: empty_catches

import 'dart:convert';

import 'package:bzabcflutter/app/data/remote/bzbackend_exception/bzbackend_exception.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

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
    this.userLogin,
  );

  Map<String, String> get authHeaders => {
        "Accept": "application/json",
        "Content-type": "application/x-www-form-urlencode",
      };

  Map<String, String> get apiHeaders => {
        "Accept": "application/json",
        "Authorization": "Bearer $authToken",
      };
}

class ProfileHelper {
  String? currentId;
  final Map<String, UserProfile> _profiles = {};

  UserProfile? get currentProfile => _profiles[currentId];
}

class NetworkHelper extends GetConnect {
  /// JSON Keys
  static const String keyError = 'Error';
  static const String keyUserId = 'user_id';
  static const String keyUsername = 'user_name';
  static const String keyAvatar = 'user_avatar';
  static const String keyClassRooms = 'classrooms';

  /// Constants
  static const jsonFormKey = 'jsonStr';

  authorize(String userlogin, String password) async {
    try {} catch (e) {
      if (kDebugMode) {
        print("error occured");
      }
    }
  }

  callGet(UserProfile profile, String url, Map<String, dynamic>? query) async {
    var result = await get(
      url,
      query: query,
      headers: profile.apiHeaders,
    );
    switch (result.statusCode) {
      case 200:
        return (result.body);
      default:
        throw BzBackendException(result.body);
    }
  }

  callPost(UserProfile profile, String url, Map<String, dynamic>? data) async {
<<<<<<< HEAD
    var body = jsonFormKey + '=' + Uri.encodeQueryComponent(jsonEncode(data));
=======
    var body = '$JSON_FORMKEY=${Uri.encodeQueryComponent(jsonEncode(data))}';
>>>>>>> review
    var result = await post(
      url,
      body,
      headers: profile.apiHeaders,
    );
    switch (result.statusCode) {
      case 200:
        return (result.body);
      default:
        throw BzBackendException(result.body);
    }
  }
}

class BzApi extends GetxService {
  late ProfileHelper profileHelper;
  late NetworkHelper networkHelper;

  Future<BzApi> init() async {
    profileHelper = ProfileHelper();
    networkHelper = NetworkHelper();
    return this;
  }

  /// Backend Strings
  static const base = 'https://api.gravitybrain.com';

  /// authorization
  static const auth = '1.0/session'; // POST
  static const studentLogin = '1.0/auth/student-login'; // POST

  /// profile and information
  static const user = '1.0/user'; // GET
  static const studentsMy = '1.0/students/my'; // GET
  static const addresses = '1.0/user/addresses'; // GET

  /// Messaging
  static const messagesUnread = '1.0/messages/unread';

  static url(String uri) => "$base/$uri";

  callStudentLogin(String userLogin) async {
    await callGenericPost(profileHelper.currentProfile, url(studentLogin),
        {"username": userLogin});
  }

  callGenericPost(UserProfile? profile, String callPath,
      Map<String, dynamic> params) async {
    if (profile == null) throw BzBackendException("No user profile context!");

    var uri = url(callPath);
    var result = await networkHelper.callPost(profile, uri, params);

    if (result.containsKey("data")) {
      if (result["data"].containsKey("token")) {
        profile.authToken = result['data']['token'];

<<<<<<< HEAD
=======
        /// : Handle refresh token
>>>>>>> review
      }
    }
    return result;
  }
}

abstract class BzMethod {
  String path;

  BzMethod(this.path);

  call(parameters);
}
/*
class BzGet extends BzMethod {

  BzGet(String path) : super(path);

  call(parameters) async {
    var result = await get(path);

  }
}

 */