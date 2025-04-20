import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/model/chat_message_model.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/notification.dart';
import 'package:bzabcflutter/app/modules/announcements/controllers/assignment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class AnnouncementsView extends BaseView<AnnouncementsController> {
  AnnouncementsView({super.key});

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
  String? appBarText() {
<<<<<<< HEAD
    // T
    return AppStrings.announcements.tr + " (1)";
=======
    // : implement appBarText
    return "${AppStrings.announcements.tr} (1)";
>>>>>>> review
  }

  @override
  Widget body(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: ListView.builder(
            reverse: true,
            padding: const EdgeInsets.all(20),
            itemCount: messages.length,
            itemBuilder: (BuildContext context, int index) {
              final ChatMessage message = messages[index];
              return NotificationWidget(
                message: message,
              );
            },
          ),
        ),
      ],
    );
  }
}
