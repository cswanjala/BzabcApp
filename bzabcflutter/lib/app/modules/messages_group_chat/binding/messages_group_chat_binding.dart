import 'package:bzabcflutter/app/modules/messages_group_chat/controllers/messages_group_chat_controller.dart';
import 'package:get/get.dart';

class MessagesGroupChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagesGroupChatController>(
      () => MessagesGroupChatController(),
    );
  }
}
