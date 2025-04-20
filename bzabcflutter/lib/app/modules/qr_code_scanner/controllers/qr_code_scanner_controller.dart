import 'package:bzabcflutter/app/core/base/base_login_controller.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../core/utils/system_sounds.dart';

class QrCodeScannerController extends BaseLoginController
    with GetSingleTickerProviderStateMixin {
  var barcode = ''.obs;
  List<String> barcodes = [];
  RxBool isStarted = true.obs;
  bool _isLoading = false;

  late final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  MobileScannerController controller = MobileScannerController(
    torchEnabled: false,
    formats: [BarcodeFormat.qrCode],
    facing: CameraFacing.back,
  );

  @override
  void onHidden() {}

  @override
  onInit() {
    controller.start();
    super.onInit();
    showBaseWidgets.value = false;
  }

  void qrCheck(String qrValue) async {
    if (_isLoading) return;
    if (barcodes.contains(qrValue)) return;

    barcodes.add(qrValue);
    Get.find<SystemSounds>().playCameraClick();
    controller.stop();
    controller.start();
    _isLoading = true;

    if (await _localStorage.containsKey(key: 'token')) {
      var qrLoginService = _authRepository.confirmQrcode(qrValue);
      callDataService(
        qrLoginService,
        onSuccess: (response) {
          _isLoading = false;
        },
        onError: (e) {
          barcodes.remove(qrValue);
          _isLoading = false;
          showErrorMessage("Not Authenticated. Plese login again");
        },
      );
    }
  }
}
