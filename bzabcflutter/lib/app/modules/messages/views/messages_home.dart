import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/messages/controllers/messages_controller.dart';
import 'package:bzabcflutter/app/modules/messages/widgets/messages_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class MessagesHome extends BaseView<MessagesController> {
  MessagesHome({super.key});

  @override
  Widget body(BuildContext context) {
    return const MessagesList();
  }

  @override
  String? appBarText() {
    return AppStrings.chats.tr;
  }

<<<<<<< HEAD
=======
  // @override
  // PreferredSizeWidget? appBar(BuildContext context) {
  //   // : implement appBar
  //   return AppBar(
  //     brightness: Brightness.dark,
  //     elevation: 8,
  //     leading: IconButton(
  //       icon: Icon(Icons.menu),
  //       color: Colors.white,
  //       onPressed: () {},
  //     ),
  //     title: Text(
  //       'Inbox',
  //       style: TextStyle(
  //         color: Colors.white,
  //       ),
  //     ),
  //     actions: <Widget>[
  //       IconButton(
  //         icon: Icon(Icons.search),
  //         color: Colors.white,
  //         onPressed: () {},
  //       ),
  //     ],
  //   );
  // }
>>>>>>> review
}
