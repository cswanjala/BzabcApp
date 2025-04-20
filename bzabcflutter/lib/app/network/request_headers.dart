// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/data/local/db/local_data_source_impl.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' as getx;
import 'package:hive/hive.dart';

class RequestHeaderInterceptor extends InterceptorsWrapper {
  final PreferenceManager _localStorage =
      getx.Get.find(tag: (PreferenceManager).toString());

  Dio api = Dio();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    String accessToken = '';
    if (options.path == options.baseUrl + '/user-rewards') {
      accessToken =
          await _localStorage.secureStorageRead(key: 'parent_or_teacher_token');
    }
    if (accessToken.isEmpty) {
      accessToken = await _localStorage.secureStorageRead(key: 'token');
    }

    if (options.contentType == Headers.formUrlEncodedContentType) {
      options.headers.addAll({"Authorization": "Bearer $accessToken"});
    } else {
      options.headers.addAll(getCustomHeaders(accessToken));
    }

    super.onRequest(options, handler);
  }

  @override
<<<<<<< HEAD
  void onError(DioError error, ErrorInterceptorHandler handler) async {
=======
  void onError(DioException err, ErrorInterceptorHandler handler) async {
>>>>>>> review

    if (err.response == null) {
      return handler.next(err);
    }

    final api =
        err.requestOptions.path.replaceAll(err.requestOptions.baseUrl, '');

    if (api == '/user-rewards') {
      return handler.next(err);
    }

    if (api == '/signUp/confirmation/resend') {
      return handler.next(err);
    }

    if (api == '/parents' &&
        err.requestOptions.method.toLowerCase() == 'delete') {
      return handler.next(err);
    }

    if (err.response?.statusCode == 422) {
      // if (lastPathComponent == '/user') {
      //   return handler.next(error);
      // }
      // if (lastPathComponent == '/session') {
      //   return handler.next(error);
      // }
      // if (lastPathComponent == '/auth/reset-password') {
      //   return handler.next(error);
      // }
      // if (error.requestOptions.path
      //     .contains(RegExp(r'/user-rewards/transaction/[0-9]+'))) {
      //   return handler.next(error);
      // }
      // if (error.requestOptions.path
      //     .contains(RegExp(r'/signUp/parent/validate/[0-9]+'))) {
      //   print('#### Skip logout');
      //   return handler.next(error);
      // }
      // if (error.requestOptions.path
      //     .contains(RegExp(r'/signUp/parent/validate/[0-9]+'))) {
      //   print('#### Skip logout');
      // }
      // code update:: if an unprocessed entity is found show error to be handled
      return handler.next(err);
    }

    if (err.response?.statusCode != 200) {
      try {
        if (await _localStorage.containsKey(key: 'refresh_token')) {
          if (await refreshToken()) {
            return handler.resolve(await _retry(err.requestOptions));
          } else {
            logOut();
          }
        } else {
          logOut();
        }
      } catch (e) {
        logOut();
      }
    }

    return handler.next(err);
  }

  logOut() {
    LocalDataSourceImpl.authUserResponse.value = [];
    getx.Get.find<Box>(tag: userResponseBoxConst).clear();

    _localStorage.secureStorageDeleteAuthDataExeptRememberMe().then((value) {
      getx.Get.offAllNamed(Routes.landing);
    });
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    return api.request<dynamic>(requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: options);
  }

  Future<bool> refreshToken() async {
    final accessToken = await _localStorage.secureStorageRead(key: 'token');
    if (accessToken.isEmpty) {
      return false;
    }
    final refreshToken =
        await _localStorage.secureStorageRead(key: 'refresh_token');
    if (refreshToken.isEmpty) {
      return false;
    }

    final expireAt = await _localStorage.secureStorageRead(key: 'expire_at');
    final intExpireAt = int.tryParse(expireAt);
    if (intExpireAt != null) {
      final ts = DateTime.now().millisecondsSinceEpoch ~/
          Duration.millisecondsPerSecond;
      if (ts >= intExpireAt) {
        return false;
      }
    }

    try {
      final response = await api.post('${DioProvider.baseUrl}/session/refresh',
          options: Options(
            headers: getCustomHeaders(accessToken),
          ),
          data: {'refreshToken': refreshToken});

      if (response.statusCode == 201 || response.statusCode == 200) {
        final tokenResponse = TokenResponse.fromJson(response.data['data']);

        if (tokenResponse.token == null || tokenResponse.refreshToken == null) {
          return false;
        }

        await _localStorage.secureStorageWriteMultipe(values: {
          "token": tokenResponse.token ?? '',
          "refresh_token": tokenResponse.refreshToken ?? '',
          "expire_at": tokenResponse.expiresAt ?? 0,
        });

        return true;
      }
    } catch (e) {
<<<<<<< HEAD
      if (kDebugMode) {
        print('#### session/refresh error = $e');
      }
=======
>>>>>>> review
    }

    return false;
  }

  Map<String, String> getCustomHeaders(String accessToken) {
    dynamic customHeaders;
    if (accessToken.isEmpty) {
      customHeaders = {'content-type': 'application/json'};
    } else {
      customHeaders = apiHeaders(accessToken);
    }
    return customHeaders;
  }

  Map<String, String> get authHeaders => {
        "Accept": "application/json",
        "Content-type": "application/x-www-form-urlencode",
      };

  static Map<String, String> apiHeaders(String authToken) => {
        "Accept": "application/json",
        'content-type': 'application/json',
        "Authorization": "Bearer $authToken",
      };
}
