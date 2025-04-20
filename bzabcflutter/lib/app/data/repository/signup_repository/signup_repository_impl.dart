import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/remote/signup_remote_data_source/signup_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/signup_repository/signup_repository.dart';

import 'package:get/get.dart';

class SignupRepositoryImpl implements SignupRepository {
  final SignupRemoteDataSource _signupRemoteSource =
      Get.find(tag: (SignupRemoteDataSource).toString());

  @override
  Future<bool> signupParentValidate(String email, String password) {
    return _signupRemoteSource.signupParentValidate(email, password);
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
    return _signupRemoteSource.signUpParent(
      parentEmail: parentEmail,
      parentPassword: parentPassword,
      studentUsername: studentUsername,
      studentPassword: studentPassword,
      address1: address1,
      address2: address2,
      city: city,
      country: country,
      parentAvatar: parentAvatar,
      parentFirstName: parentFirstName,
      parentLastname: parentLastname,
      parentUsername: parentUsername,
      region: region,
      studentAvatar: studentAvatar,
      studentDateOfBirth: studentDateOfBirth,
      studentFirstName: studentFirstName,
      studentGender: studentGender,
      studentLastName: studentLastName,
      studentAge: studentAge,
      telephone: telephone,
      zip: zip,
    );
  }
}
