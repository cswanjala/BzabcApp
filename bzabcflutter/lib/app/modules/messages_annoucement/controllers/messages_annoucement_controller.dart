import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:get/get.dart';

class MessagesAnnoucementController extends BaseController {
  final pagingController = PagingController();

  late final MessagesRepository _messagesRepository =
      Get.find(tag: (MessagesRepository).toString());

  var alertMessages = [].obs;
  Rx<MessageUIState> announcementMessageState = MessageUIState.loading.obs;

  @override
  void onInit() {
    getAlertMessages();
    super.onInit();
  }

  @override
  void onClose() {
    alertMessages.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }

  void getAlertMessages() async {
    alertMessages.value = [];
    announcementMessageState.value = MessageUIState.loading;
    var alertService =
        _messagesRepository.getAllEvents(filterType: "announcement");
    callDataService(
      alertService,
      onSuccess: _handleMessagesFetchSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        }
        announcementMessageState.value = MessageUIState.error;
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleMessagesFetchSuccess(
      BaseResponse<GetMessagesResponse> response) async {
    alertMessages.addAll(response.data.data);
    announcementMessageState.value = MessageUIState.ready;
  }
}
