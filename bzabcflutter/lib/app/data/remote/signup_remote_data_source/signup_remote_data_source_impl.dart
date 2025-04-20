import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/signup_remote_data_source/signup_remote_data_source.dart';

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class SignupRemoteDataSourceImpl extends BaseRemoteSource
    implements SignupRemoteDataSource {
  @override
  Future<bool> signupParentValidate(String email, String password) {
    var endpoint = "${DioProvider.baseUrl}/signUp/parent/validate/1";
    var dioCall = dioClient.post(endpoint, data: {
      "email": email,
      "password": password,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return true;
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TokenResponse>> signUpParent({
    required String parentEmail,
    String? parentFirstName,
    String? parentLastname,
    String? parentUsername,
    required String parentPassword,
    String? address1,
    String? address2,
    String? city,
    String? region,
    String? country,
    String? telephone,
    String? zip,
    String? parentAvatar,
    required String studentUsername,
    required String studentPassword,
    String? studentFirstName,
    String? studentLastName,
    String? studentDateOfBirth,
    String? studentGender,
    String? studentAvatar,
    int? studentAge,
  }) {
    var endpoint = "${DioProvider.baseUrl}/signUp/parent";
    var dioCall = dioClient.post(endpoint, data: {
      "step1": {
        "email": parentEmail,
        "firstName": parentFirstName,
        "lastName": parentLastname,
        "userName": parentUsername,
        "password": parentPassword,
        "addressLine1": address1,
        "city": city,
        "region": region,
        "country": country,
        "telephone": telephone,
        "zip": zip,
        "avatar": parentAvatar,
      },
      "step2": {
        "username": studentUsername,
        "password": studentPassword,
        "firstName": studentFirstName,
        "lastName": studentLastName,
        "dateOfBirth": studentDateOfBirth,
        "gender": studentGender,
        "avatarCropped": studentAvatar,
        "age": studentAge,
      },
    });

    try {
      return callApiWithErrorParser(dioCall).then(
        (response) => BaseResponse<TokenResponse>.fromJson(response.data),
      );
    } catch (e) {
      rethrow;
    }
  }
}
