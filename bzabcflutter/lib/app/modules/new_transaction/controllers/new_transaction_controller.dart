import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/core/alertDialog.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_transaction_response.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewTransactionController extends BaseController {
  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  int studentId = Get.arguments['student_id'];
  UserReward? userReward = Get.arguments['user_reward'];
  Function? onDoneAction = Get.arguments['on_done_action'];

  final pagingController = PagingController();
  late TextEditingController actionController,
      amountController,
      descriptionController;

  late FocusNode actionFocusNode, amountFocusNode, descriptionFocusNode;
  var actionErrorText = ''.obs;
  var amountErrorText = ''.obs;
  var descriptionErrorText = ''.obs;
  final String _spentTitle = 'spent';
  final String _earnedTitle = 'earned';

  bool get canSpent {
    return (userReward != null && userReward!.walletPoints > 0);
  }

  @override
  void onInit() {
    super.onInit();

    actionController = TextEditingController();
    if (!canSpent) {
      actionController.text = _earnedTitle;
    }
    amountController = TextEditingController();
    descriptionController = TextEditingController();

    actionFocusNode = FocusNode();
    amountFocusNode = FocusNode();
    descriptionFocusNode = FocusNode();
    showBaseWidgets.value = false;
  }

  @override
  void onClose() {
    super.onClose();

    actionErrorText.close();
    amountErrorText.close();
    descriptionErrorText.close();
  }

  @override
  void dispose() {
    actionController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

   @override
  void onHidden() {
  }

  void validate() {
    String actionError = 'Action is required.';
    String amountError = 'Amount is required';
    String descriptionError = 'Description is required';

    if (actionController.text.trim().isEmpty) {
      actionErrorText.value = actionError;
      showErrorMessage(actionError);
    } else {
      actionErrorText.value = '';
    }

    if (amountController.text.trim().isEmpty ||
        int.tryParse(amountController.text) == null ||
        int.parse(amountController.text) <= 0) {
      amountErrorText.value = amountError;
      showErrorMessage(amountError);
    } else {
      amountErrorText.value = '';
    }

    if (descriptionController.text.trim().isEmpty) {
      descriptionErrorText.value = descriptionError;
    } else {
      descriptionErrorText.value = '';
    }

    if (actionErrorText.isEmpty &&
        amountErrorText.isEmpty &&
        descriptionErrorText.isEmpty) {
      _sendData();
    }
  }

  void _sendData() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;
    final amount = int.parse(amountController.text);
    final service = _userRepository.addUserRewardsTransaction(
        studentId, actionController.text, amount, descriptionController.text);

    callDataService(
      service,
      onSuccess: _handleFetch,
      onError: (e) {
        if (e is BaseApiException) {
          if (e.errors != null) {
            if (e.errors!.keys.toList().contains('action')) {
              showErrorMessage(e.errors!['action']![0]);
            } else {
              showErrorMessage(e.message);
            }
          }
        } else if (e is BaseException) {
          showMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  Future<void> showPicker(BuildContext context) async {
    showAlertBox(context,
        title: "Choose Action",
        content: Container(
          width: 300,
          height: 150,
          alignment: Alignment.center,
          padding: const EdgeInsets.only(top: 25),
          child: Scrollbar(
            child: ListView.builder(
              itemBuilder: (context, int index) {
                return Material(
                  child: ListTile(
                    onTap: () {
                      actionController.text =
                          index == 0 ? _spentTitle : _earnedTitle;
                      actionErrorText.value = '';
                      Get.back();
                    },
                    title: ThemeText.subheading(
                      index == 0 ? _spentTitle : _earnedTitle,
                      align: TextAlign.center,
                    ),
                  ),
                );
              },
              itemCount: 2,
            ),
          ),
        ),
        cancelText: "Cancel", onCancelClicked: () {
      Get.back();
    });
  }

  void _handleFetch(
      BaseResponse<UserRewardsTransactionResponse> response) async {
    if (onDoneAction != null) {
      onDoneAction!(response.data.userReward);
    }

    Get.back();
  }
}
