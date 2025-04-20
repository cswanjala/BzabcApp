import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class MessagesHeader extends StatelessWidget {
  final Widget child;
  const MessagesHeader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: ThemeColor.skyBlueColor.withOpacity(0.25),
          ),
        ),
      ),
      padding: EdgeInsets.only(
        top: ScreenHelpers.isMobile ? 7 : 33,
        bottom: ScreenHelpers.isMobile ? 8 : 20,
      ),
      margin: EdgeInsets.only(left: ScreenHelpers.isMobile ? 10 : 20),
      child: child,
    );
  }
}
