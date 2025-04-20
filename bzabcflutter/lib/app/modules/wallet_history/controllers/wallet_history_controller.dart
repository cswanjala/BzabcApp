import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_history_response.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:get/get.dart';

class WalletHistoryController extends BaseController {
  int learnerId = Get.arguments;
  final pagingController = PagingController();
  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  var historyItems = <UserRewardHistory>[].obs;
  var fetchDone = false.obs;

  @override
  void onInit() {
    super.onInit();
    showBaseWidgets.value = false;
    _fetchData();
  }

  @override
  void onClose() {
    historyItems.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }

  void _fetchData() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    final service = _userRepository.getUserRewardsHistory(learnerId);

    callDataService(
      service,
      onSuccess: _handleFetch,
      onError: (e) {
        if (e is AppException) {
          fetchDone.value = true;
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleFetch(BaseResponse<UserRewardsHistoryResponse> response) async {
    fetchDone.value = true;
    historyItems.value = response.data.items;
  }
}
