import 'package:bzabcflutter/app/modules/wallet_history/controllers/wallet_history_controller.dart';
import 'package:get/instance_manager.dart';

class WalletHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WalletHistoryController>(() => WalletHistoryController());
  }
}
