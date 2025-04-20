import 'dart:async';

import 'package:bzabcflutter/app/core/base/base_login_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/qrcode_result_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:get/get.dart';

class QrCodeGeneratorController extends BaseLoginController
    with GetSingleTickerProviderStateMixin {
  var qrString = ''.obs;
  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  Timer? timer;

  @override
  void onInit() {
    super.onInit();

    generateQrCode();
  }

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void generateQrCode() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var qrCodeService = _authRepository.generateQrcode();
    callDataService(
      qrCodeService,
      onSuccess: (BaseResponse<QrCodeResultResponse> response) {
        _handleQrCode(response);
      },
      onError: (e) {
        showErrorMessage('Error  $e');
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleQrCode(BaseResponse<QrCodeResultResponse> response) async {
    qrString.value = response.data.token;

    timer = Timer.periodic(const Duration(seconds: 5), (Timer t) async {
      var qrCodeLoginService =
          await _authRepository.checkQrCode(qrString.value);
      if (qrCodeLoginService != false) {
        handleParentLoginSuccess(qrCodeLoginService);
      } else {}
    });
  }
}
