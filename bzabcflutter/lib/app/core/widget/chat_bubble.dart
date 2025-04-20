import 'package:flutter/material.dart';
import 'package:native_device_orientation/native_device_orientation.dart';
import 'package:bzabcflutter/app/core/model/chat_message_model.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.isMe,
    required this.isSameUser,
    required this.message,
  });

  final bool isMe;
  final bool isSameUser;
  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return NativeDeviceOrientationReader(builder: (context) {
      final orientation = NativeDeviceOrientationReader.orientation(context);

      final isLandscapeLeft = orientation == NativeDeviceOrientation.landscapeLeft;
      final isLandscapeRight = orientation == NativeDeviceOrientation.landscapeRight;

      final alignment = isMe
          ? isLandscapeLeft ? Alignment.topRight : Alignment.topLeft
          : isLandscapeLeft ? Alignment.topLeft : Alignment.topRight;

      final bubbleColor = isMe ? Theme.of(context).primaryColor : Colors.white;
      final textColor = isMe ? Colors.white : Colors.black54;

      return SafeArea(
        left: isLandscapeLeft,
        right: isLandscapeRight,
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              alignment: alignment,
              child: Container(
                constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.80),
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: bubbleColor,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Text(
                  message.text,
                  style: TextStyle(color: textColor),
                ),
              ),
            ),
            if (!isSameUser)
              Row(
                mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                children: <Widget>[
                  if (!isMe) ...[
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 2,
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 15,
                        backgroundImage: AssetImage(message.sender.imageUrl),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Text(
                    message.time,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
          ],
        ),
      );
    });
  }
}
