// ignore_for_file: empty_catches

import 'dart:convert';

import 'package:bzabcflutter/app/data/model/subscription/user_profile.dart';
import 'package:bzabcflutter/app/data/remote/bzbackend_exception/bzbackend_exception.dart';

import 'package:get/get.dart';

class NetworkHelper extends GetConnect {
  /// JSON Keys
  static const String keyError = 'Error';
  static const String keyUserId = 'user_id';
  static const String keyUsername = 'user_name';
  static const String keyAvatar = 'user_avatar';
  static const String keyClassrooms = 'classrooms';

  /// Constants
  static const jsonFormKey = 'jsonStr';

  authorize(String userlogin, String password) async {
    // ignore: empty_catches
    try {} catch (e) {}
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
    var body = jsonFormKey + '=' + Uri.encodeQueryComponent(jsonEncode(data));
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
