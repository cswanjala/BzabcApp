import 'dart:ui';

import 'package:bzabcflutter/app/core/model/chat_message_model.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:native_device_orientation/native_device_orientation.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.message,
  });

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return NativeDeviceOrientationReader(builder: (context) {
      final orientation = NativeDeviceOrientationReader.orientation(context);

      return SafeArea(
          left: orientation == NativeDeviceOrientation.landscapeLeft
              ? true
              : false,
          right: orientation == NativeDeviceOrientation.landscapeRight
              ? true
              : false,
          child: Stack(
            alignment: Alignment.topLeft,
            fit: StackFit.loose,
            children: <Widget>[
              Container(
                alignment: Alignment.topLeft,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.80,
                      ),
                      padding: const EdgeInsets.only(
                          top: 10, bottom: 10, left: 50, right: 10.0),
                      margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 0),
                      decoration: BoxDecoration(
                        color: const Color(0xb8ffffff),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 2,
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            message.text,
                            maxLines: 3,
                            style: const TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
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
                      radius: 22,
                      backgroundImage: AssetImage(message.sender.imageUrl),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    message.sender.name,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.colorAccent,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    message.time,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ],
              )
            ],
          ));
    });
  }
}
