import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/circle_neumorphic_button.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class DashboardListWidget extends AppWidgetState {
  final String title;
  final IconData leadingIcon;
  final Color backColor;
  final void Function()? onTap;
  final String? text;
  const DashboardListWidget(
      {super.key,
      required this.title,
      required this.leadingIcon,
      required this.backColor,
      this.onTap,
      this.text});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(
          left:ScreenHelpers.isMobile ? 13 : 25,
          right:ScreenHelpers.isMobile ? 13 : 25,
          // top:ScreenHelpers.isMobile ? 13 : 20,
          // bottom:ScreenHelpers.isMobile ? 13 : 20
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(30)),
          color: backColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(flex: 1, child: SizedBox()),
            CircleNeumorphicButton(
              icon: Icon(
                leadingIcon,
                color: Colors.white,
                size:ScreenHelpers.isMobile ? 24 : 50,
              ),
              backgroundColor: backColor,
            ),
            const Expanded(flex: 2, child: SizedBox()),
            ThemeText.subheading(
              title,
              color: Colors.white,
              fontSize:ScreenHelpers.isMobile ? 16.sp : 17.sp,
            ),
            isMobile
                ? ThemeHelper.verticalSpaceTiniest
                : ThemeHelper.verticalSpaceSmall,
            text != null
                ? ThemeText.caption(
                    text!,
                    fontSize:ScreenHelpers.isMobile ? 9 : 16,
                    color: Colors.white.withOpacity(0.7),
                  )
                : const SizedBox(),
            const Expanded(flex: 1, child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
