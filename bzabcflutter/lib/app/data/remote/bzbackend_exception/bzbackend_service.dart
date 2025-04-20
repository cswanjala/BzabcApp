import 'dart:convert';

import 'package:bzabcflutter/app/data/remote/bzapi.dart';
import 'package:bzabcflutter/app/modules/quiz/model/quiz_report.dart';
import 'package:bzabcflutter/app/data/remote/profile_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// bzbackend_service.dart
///
/// A GetX Service providing access to the server API.
///
class BzBackendService extends GetxService {
  /// JSON Keys
  static const String jsonkeyError = 'Error';
  static const String jsonkeyUserId = 'user_id';
  static const String jsonKeyUsername = 'user_name';
  static const String jsonKeyAvatar = 'user_avatar';
  static const String jsonKeyClassrooms = 'classrooms';

  /// Constants
  static const jsonFormKey = 'jsonStr';
  static const postHeaders = {
    "Accept": "application/json",
    "Content-type": "application/x-www-form-urlencoded",
  };

  /// We use a helper for network
  BzBackend? backend;

  /// Dynamic asset specs
  ClassroomBundleSpec bundleSpec = ClassroomBundleSpec();

<<<<<<< HEAD
  /// State
  // ignore: unused_field
  bool _authorized = false;
=======
>>>>>>> review

  Future<BzBackendService> init() async {
    backend = BzBackend(this);
    return this;
  }

  /// authorize() must be called first to obtain the session token.
  authorize(String userlogin, String password) async {
    try {
<<<<<<< HEAD
      await backend?.authorize(userlogin, password);
      _authorized = true;
=======
>>>>>>> review
      return "Ok";
    } on BzBackendException {
      return "Error";
    }
  }

  callMethodUser(String callpath, Map<String, dynamic> parameters) async {
    try {
      var result = await backend?.callUser(callpath, parameters);
      return (result.body);
    } on BzBackendException {
<<<<<<< HEAD
      if(kDebugMode){
        print("error occurred");
      }
=======
      /// : Error handle
>>>>>>> review
    }
  }

  /// Call one of the API endpoints - package parameters in standard form
  callMethodPost(String callpath, Map<String, dynamic> parameters) async {
    try {
      var result = await backend?.callPost(callpath, parameters);
      return (result);
    } on BzBackendException {
<<<<<<< HEAD
      /// 
=======
      /// : Error handle
>>>>>>> review
    }
  }

  ///
  callMethodGet(String callpath, Map<String, dynamic>? query) async {
    try {
      var result = await backend?.callGet(callpath, query);
      return (result);
    } on BzBackendException {
      ///
    }
  }

  /// Fetch data from hosting.  This is a very plain http get.
  fetchData(String url) async {
    try {
      var result = await backend?.fetchData(url);
      return (result.body);
    } on BzBackendException {
<<<<<<< HEAD
      /// 
=======
      /// : Error handler
>>>>>>> review
    }
  }

  /// ????
  fetchAsset() async {}

  getLogin(String userlogin, String password, bool remember) async {
    return await backend?.getLogin(userlogin, password, remember);
  }

  getCourse(String classId, String url) async {
    return await backend?.getCourse(classId, url);
  }

  getProgress(String classId) async {
    return await backend?.getProgress(classId);
  }

  sendProgress(String classId, String lessonId, QuizReport report) async {
    return await backend?.sendProgress(classId, lessonId, report);
  }
}

class BzBackendException implements Exception {
<<<<<<< HEAD
  dynamic httpResult;
=======
  final dynamic httpResult;
>>>>>>> review

  BzBackendException(this.httpResult);
}

class BzBackend extends GetConnect {
  static const apiUriLogin =
      'https://schools.gravitybrain.com/api/classrooms';
  static const apiUriReport = 'https://schools.gravitybrain.com/api/reports';
  static const apiUriProgress =
      'https://schools.gravitybrain.com/api/progress';

  String? authToken;

  /// API endpoints wip

  BzBackendService myBzService;

  BzBackend(this.myBzService);

<<<<<<< HEAD
  /// 
=======
  /// : ugly. there's a better way
>>>>>>> review
  //boxForm(Map data) {
  //  print(jsonEncode(data));
  //  return BzBackendService.json_form_key +
  //      '=' +
  //      Uri.encodeQueryComponent(jsonEncode(data));
  // }

<<<<<<< HEAD
  ///
=======
  /// : as above
>>>>>>> review
  authForm(String user, String pass) {
    return "username=${Uri.encodeQueryComponent(user)}&password=${Uri.encodeQueryComponent(pass)}";
  }

  sendProgress(String classId, String lessonId, QuizReport report) async {
    ProfileService profileService = Get.find();
/*    var result = await post(
      BzBackendService.progress_uri,
      boxForm({
        "user_id": profileService.userId,
        "password": profileService.userPass,
        "classroom_id": classId,
        "lesson_id": lessonId,
        "score" : report.score.toString(),
        "meta_data": report.meta.toJson()
      }),
    );
    switch(result.statusCode) {
      case 200:
        return result.body;
        break;
      default:
        throw BzBackendException(result.body);
    }

 */
    var dat = jsonEncode({
      "user_id": profileService.userId,
      "password": profileService.userPass,
      "classroom_id": classId,
      "lesson_id": lessonId,
      "score": report.score.toString(),
      "meta_data": report.meta
    });
    return dat;
  }

  authorize(String userlogin, String password) async {
    var result = await post(
      BzApi.url(BzApi.auth),
      authForm(userlogin, password),
      //FormData({
      //  "username": userlogin,
      //  "password": password
      //}),
      headers: headers,
    );

    switch (result.statusCode) {
      case 200:
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
=======
>>>>>>> review
        var data = result.body;
        if (data.containsKey(BzBackendService.jsonkeyError)) {
          return Future.error(BzBackendException(result.body));
        }
        authToken = data['data']['token'];
        return data;
      default:
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
=======
>>>>>>> review
        return Future.error(BzBackendException(result.body));
    }
  }

  callGet(String callPath, Map<String, dynamic>? query) async {
    var result = await get(
      BzApi.url(callPath),
      query: query,
      headers: headers,
    );
    switch (result.statusCode) {
      case 200:
        var data = result.body;
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
        if (data.containsKey(BzBackendService.jsonkeyError)) {
=======
        if (data.containsKey(BzBackendService.JSONKEY_ERROR)) {
>>>>>>> review
          return Future.error(BzBackendException(result.body));
        }
        return data;
      default:
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
=======
>>>>>>> review
        return Future.error(BzBackendException(result.body));
    }
  }

  callUser(String callPath, Map<String, dynamic> parameters) async {
    var result = await post(
      BzApi.url(callPath),
      parameters,
      headers: headers,
    );
    switch (result.statusCode) {
      case 200:
        var data = result.body;
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
        if (data.containsKey(BzBackendService.jsonkeyError)) {
=======
        if (data.containsKey(BzBackendService.JSONKEY_ERROR)) {
>>>>>>> review
          return Future.error(BzBackendException(result.body));
        }
        return data;
      default:
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
=======
>>>>>>> review
        return Future.error(BzBackendException(result.body));
    }
  }

  callPost(String callPath, Map<String, dynamic> parameters) async {
    var result = await post(
      BzApi.url(callPath),
      parameters,
      //boxForm(parameters),
      headers: headersu,
    );

    switch (result.statusCode) {
      case 200:
        var data = result.body;
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
        if (data.containsKey(BzBackendService.jsonkeyError)) {
=======
        if (data.containsKey(BzBackendService.JSONKEY_ERROR)) {
>>>>>>> review
          return Future.error(BzBackendException(result.body));
        }
        return data;
      default:
<<<<<<< HEAD
        if (kDebugMode) {
          print(result.body);
        }
=======
>>>>>>> review
        return Future.error(BzBackendException(result.body));
    }
  }

  fetchData(String url) async {
    var result = await get(url);
    switch (result.statusCode) {
      case 200:
        return result.body;
      default:
        throw BzBackendException(result.body);
    }
  }

  getLogin(String userlogin, String password, bool remember) async {
    var result = await post(
        apiUriLogin,
        {
          "login": userlogin,
          "password": password,
        },
        headers: BzBackendService.postHeaders);

    switch (result.statusCode) {
      case 200:
        return result.body;
      default:
<<<<<<< HEAD

        /// 
        throw BzBackendException(result.body);
=======
        throw BzBackendException(result.body);
      // return result.body;
      // break;
>>>>>>> review
    }
  }

  getCourse(String classId, String url) async {
    url = url.replaceAll("http://", "https://");
    var result = await get(url);

    switch (result.statusCode) {
      case 200:
        //print(result.body);
        return result.body;
      default:
        throw BzBackendException(result.body);
    }
  }

  getProgress(String classId) async {
    ProfileService profileService = Get.find();
    var result = await post(
        apiUriReport,
        {
          "user_id": profileService.userId,
          "password": profileService.userPass,
          "classroom_id": classId
        },
        headers: BzBackendService.postHeaders);

    switch (result.statusCode) {
      case 200:
        return result.body;
      default:
        throw BzBackendException(result.body);
    }
  }

  /// Utils
  Map<String, String> get headers => authToken != null
      ? {
          "Accept": "application/json",
          "Content-type": "application/x-www-form-urlencoded",
          "Authorization": "Bearer $authToken",
        }
      : {
          "Accept": "application/json",
          "Content-type": "application/x-www-form-urlencoded",
        };

  /// Utils
  Map<String, String> get headersu => authToken != null
      ? {
          "Accept": "application/json",
          //"Content-type": "application/x-www-form-urlencoded",
          "Authorization": "Bearer $authToken",
        }
      : {
          "Accept": "application/json",
          //"Content-type": "application/x-www-form-urlencoded",
        };
}
