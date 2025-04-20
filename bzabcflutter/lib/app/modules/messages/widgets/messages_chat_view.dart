import 'package:bzabcflutter/app/core/model/chat_message_model.dart';
import 'package:bzabcflutter/app/core/model/chat_user_model.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/chat_bubble.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:flutter/material.dart';

class MessagesChatView extends StatelessWidget {
  final ChatUser user;

  const MessagesChatView({super.key, required this.user});

  _sendMessageArea(context) {
    return Container(
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
      ),
      height: 70,
      color: Colors.white,
      child: Row(
        children: <Widget>[
          IconButton(
            icon: const Icon(Icons.photo),
            iconSize: 25,
            color: Theme.of(context).primaryColor,
            onPressed: () {},
          ),
          Expanded(
            child: FormInputFieldContainer(
              borderColor: const Color(0xff8B8B8B).withOpacity(0.3),
              backgroundColor: AppColors.greyprogressBar2Color.withOpacity(0.5),
              borderWidth: 1,
              borderRadius: 17,
              underlineBorder: false,
              labelTextStyle: ThemeStyle.subheadingStyle
                  .copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
              onFieldSubmitted: (value) {},
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.text,
              hintText: "Send a message..",
              textStyle: ThemeStyle.subheadingStyle.copyWith(
                  fontWeight: FontWeight.bold, color: AppColors.black),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            iconSize: 25,
            color: Theme.of(context).primaryColor,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int? prevUserId;
    return Column(
      children: <Widget>[
        Expanded(
          child: ListView.builder(
            reverse: true,
            padding: const EdgeInsets.all(20),
            itemCount: messages.length,
            itemBuilder: (BuildContext context, int index) {
              final ChatMessage message = messages[index];
              final bool isMe = message.sender.id == currentUser.id;
              final bool isSameUser = prevUserId == message.sender.id;
              prevUserId = message.sender.id;
              return ChatBubble(
                  message: message, isMe: isMe, isSameUser: isSameUser);
            },
          ),
        ),
        _sendMessageArea(context),
      ],
    );
  }
}
