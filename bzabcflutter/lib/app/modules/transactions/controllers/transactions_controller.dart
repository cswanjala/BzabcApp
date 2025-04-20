import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/store/transaction_list_response.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class TransactionsController extends BaseController {
  final pagingController = PagingController();
  var transactionList = [].obs;
  final StoreRepository _storeRepository =
      Get.find(tag: (StoreRepository).toString());

  @override
  void onInit() {
    super.onInit();
    showBaseWidgets.value = false;
    getTransectionList();
  }

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    transactionList.close();
    super.onClose();
  }

  void getTransectionList() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var _transactionList = _storeRepository.getTrasactionList();

    callDataService(_transactionList, onSuccess: _handelTransactionList,
        onError: (e) {
      if (e is AppException) {
        showErrorMessage(e.message);
      }
    });

    pagingController.isLoadingPage = false;
  }

  void _handelTransactionList(
      BaseResponse<TransactionListResponse> response) async {
    for (var element in response.data.data) {
      transactionList.add(element);
    }
    return;
  }
}
