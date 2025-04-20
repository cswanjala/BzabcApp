import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

abstract class SignupRemoteDataSource {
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
  });

  Future<bool> signupParentValidate(String email, String password);
}
