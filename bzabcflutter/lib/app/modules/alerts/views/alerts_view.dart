import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/model/chat_message_model.dart';
import 'package:bzabcflutter/app/core/widget/notification.dart';
import 'package:bzabcflutter/app/modules/alerts/controllers/alerts_controller.dart';
import 'package:flutter/material.dart';

class AlertsView extends BaseView<AlertsController> {
  AlertsView({super.key});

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
    //
=======
    // : implement appBarText
>>>>>>> review
    return "Alerts" " (2)";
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
