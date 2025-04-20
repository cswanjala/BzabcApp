import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/model/chat_user_model.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/messages/controllers/messages_controller.dart';
import 'package:bzabcflutter/app/modules/messages/widgets/messages_chat_view.dart';
import 'package:bzabcflutter/app/modules/parent_dashboard/controllers/parent_dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessagesView extends BaseView<MessagesController> {
  final ChatUser user;

  MessagesView({super.key, required this.user});

  @override
  bool safeArea() {
<<<<<<< HEAD
    //
=======
    // : implement safeArea
>>>>>>> review
    return false;
  }

  @override
  dynamic appBarText() {
    return Obx(
          () => ThemeText.headingFour(
  Get.put(ParentDashboardController()).appBarTitleText.value,
        fontWeight: FontWeight.w400,
        // color: Colors.white,
        color: AppColors.white,
      ),
    );
  }

  @override
  Widget body(BuildContext context) {
    return MessagesChatView(user: user);
  }
}
