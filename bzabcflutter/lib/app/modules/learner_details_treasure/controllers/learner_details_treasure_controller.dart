import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_rates_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:get/get.dart';

class LearnerDetailsTreasureController extends BaseController {
  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final pagingController = PagingController();
  final studentId = Get.arguments['id'];
  final studentName = Get.arguments['name'];
  final studentAvatar = Get.arguments['image'];
  final bool isParentCreated = Get.arguments['isParentCreated'] ?? false;
  final String profileInfo = Get.arguments['profileInfo'] ?? '';

  var userReward = <UserReward>[].obs;
  Function? onDataChanged = Get.arguments['on_data_changed'];

  var sortedBonuses = <int>[].obs;

  int? get nearestBonus {
    if (userReward.isEmpty) return null;

    int? result;
    for (int bonus in sortedBonuses) {
      if (bonus > userReward[0].lifetimePoints) {
        result = bonus;
        break;
      }
    }
    return result;
  }

  @override
  void onInit() {
    super.onInit();

    final UserReward? _userRaward =
        Get.arguments['user_rewards'] as UserReward?;
    if (_userRaward != null) {
      userReward.value = [_userRaward];
    }

    showBaseWidgets.value = false;

    _loadRewardsRates();
  }

  @override
  void onClose() {
    super.onClose();

    sortedBonuses.close();
  }

   @override
  void onHidden() {
  }

  void onRewardChangedAction(UserReward reward) {
    userReward.value = [reward];
    if (onDataChanged != null) {
      onDataChanged!();
    }
  }

  void _loadRewardsRates() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;
    final service = _userRepository.getUserRewardsRates();

    callDataService(
      service,
      onSuccess: _handleRewardsRatesFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleRewardsRatesFetch(
      BaseResponse<UserRewardsRatesResponse> response) async {
    List<int> result = [];
    for (UserRewardsRate rate in response.data.items) {
      if (rate.type == 'bonus') {
        int? value = int.tryParse(rate.code.replaceAll('point_', ''));
        if (value != null) {
          result.add(value);
        }
      }
    }
    result.sort();
    sortedBonuses.value = result;
  }
}
