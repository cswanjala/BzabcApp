import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:get/get.dart';

class VerifyMeController extends BaseController {
  String login = Get.arguments['login'];
  String password = Get.arguments['password'];
  var isVerifycationSent = false.obs;

  late final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final pagingController = PagingController<BaseResponse<TokenResponse>>();



   @override
  void onHidden() {
  }

  void verify() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var service = _authRepository.signupConfirmation(login, password);

    callDataService(
      service,
      onSuccess: (BaseResponse<void> response) {
        pagingController.isLoadingPage = false;
        isVerifycationSent.value = true;

        Future.delayed(const Duration(seconds: 5), () {
          Get.back();
        });
      },
      onError: (e) {
        pagingController.isLoadingPage = false;
        if (e is BaseException) {
          showErrorMessage(e.message);
        }
      },
    );
  }
}
