import 'package:bzabcflutter/app/modules/messages_alert/controllers/messages_alert_controller.dart';
import 'package:bzabcflutter/app/modules/messages_annoucement/controllers/messages_annoucement_controller.dart';
import 'package:bzabcflutter/app/modules/messages_assignment/controllers/messages_assignment_controller.dart';
import 'package:bzabcflutter/app/modules/messages_chat/controllers/messages_chat_controller.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/controllers/messages_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/controllers/messages_group_chat_controller.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/controllers/messages_tabs_controller.dart';
import 'package:get/get.dart';

class MessagesTabsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagesGroupChatController>(
      () => MessagesGroupChatController(),
    );
    Get.lazyPut<MessagesTabsController>(
      () => MessagesTabsController(),
    );
    Get.lazyPut<MessagesChatController>(
      () => MessagesChatController(),
    );

    // MessagesDashboardHome:
    // MessagesGroupChatHome:
    // MessagesChatHome:
    // MessagesAssignmentHome:
    // MessagesAlertHome:
    // MessagesAnnoucementHome:

    Get.lazyPut<MessagesDashboardController>(
        () => MessagesDashboardController());

    Get.lazyPut<MessagesAssignmentController>(
        () => MessagesAssignmentController());
    Get.lazyPut<MessagesAlertController>(() => MessagesAlertController());
    Get.lazyPut<MessagesAnnoucementController>(
        () => MessagesAnnoucementController());
    // Get.lazyPut<MessagesGroupChatController>(
    //     () => MessagesGroupChatController());
    // Get.lazyPut<MessagesChatController>(() => MessagesChatController());
  }
}
