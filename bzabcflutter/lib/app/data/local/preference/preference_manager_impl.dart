import 'package:bzabcflutter/app/constants/key_constants.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '/app/data/local/preference/preference_manager.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PreferenceManagerImpl implements PreferenceManager {
  final _preference = SharedPreferences.getInstance();

// Create storage
  final storage = const FlutterSecureStorage();

  @override
  Future<String> getString(String key, {String defaultValue = ""}) {
    return _preference
        .then((preference) => preference.getString(key) ?? defaultValue);
  }

  @override
  Future<bool> setString(String key, String value) {
    return _preference.then((preference) => preference.setString(key, value));
  }

  @override
  Future<int> getInt(String key, {int defaultValue = 0}) {
    return _preference
        .then((preference) => preference.getInt(key) ?? defaultValue);
  }

  @override
  Future<bool> setInt(String key, int value) {
    return _preference.then((preference) => preference.setInt(key, value));
  }

  @override
  Future<double> getDouble(String key, {double defaultValue = 0.0}) {
    return _preference
        .then((preference) => preference.getDouble(key) ?? defaultValue);
  }

  @override
  Future<bool> setDouble(String key, double value) {
    return _preference.then((preference) => preference.setDouble(key, value));
  }

  @override
  Future<bool> getBool(String key, {bool defaultValue = false}) {
    return _preference
        .then((preference) => preference.getBool(key) ?? defaultValue);
  }

  @override
  Future<bool> setBool(String key, bool value) {
    return _preference.then((preference) => preference.setBool(key, value));
  }

  @override
  Future<List<String>> getStringList(String key,
      {List<String> defaultValue = const []}) {
    return _preference
        .then((preference) => preference.getStringList(key) ?? defaultValue);
  }

  @override
  Future<bool> setStringList(String key, List<String> value) {
    return _preference
        .then((preference) => preference.setStringList(key, value));
  }

  @override
  Future<bool> remove(String key) {
    return _preference.then((preference) => preference.remove(key));
  }

  @override
  Future<bool> clear() {
    return _preference.then((preference) => preference.clear());
  }

  @override
  Future<String> secureStorageRead({required String key}) async {
    String? value;
    try {
      value = await storage.read(key: key);
    } on PlatformException {
      storage.deleteAll();
    }

    return value ?? '';
  }

  @override
  Future<void> secureStorageDelete({required String key}) async {
    return await storage.delete(key: key);
  }

  @override
  Future<void> secureStorageDeleteAuthDataExeptRememberMe() async {
    final rememberUserNameOrEmail =
        await secureStorageRead(key: userRememberUsernameOrEmail);
    await storage.deleteAll();
    if (rememberUserNameOrEmail.isNotEmpty) {
      await storage.write(
          key: userRememberUsernameOrEmail, value: rememberUserNameOrEmail);
    }
  }

  @override
  Future<void> secureStorageWrite({required String key, required value}) async {
    return await storage.write(key: key, value: value);
  }

  @override
  Future<Map<String, dynamic>> secureStorageReadAll() async {
    Map<String, String> allValues = await storage.readAll();
    return allValues;
  }

  @override
  Future<bool> containsKey({required String key}) async {
    return await storage.containsKey(key: key);
  }

  @override
  Future<void> secureStorageWriteMultipe(
      {required Map<String, dynamic> values}) async {
    for (final entry in values.entries) {
      await storage.write(key: entry.key, value: entry.value.toString());
    }
  }
}
