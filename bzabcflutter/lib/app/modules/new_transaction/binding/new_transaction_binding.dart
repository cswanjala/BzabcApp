import 'package:bzabcflutter/app/modules/new_transaction/controllers/new_transaction_controller.dart';
import 'package:get/instance_manager.dart';

class NewTransactionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewTransactionController>(() => NewTransactionController());
  }
}
