import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:screen_layout/screen_layout.dart';

class LessonsTab extends AppWidgetState {
  final bool isSvg;
  final String imageName;
  final bool isSelected;
  final bool isIcon;
  final IconData? icon;
  final Function()? onTap;
  final Widget? child;
  const LessonsTab(this.isSvg, this.imageName, this.isSelected, this.onTap,
      {super.key, this.isIcon = false, this.icon, this.child});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: double.infinity,
        padding: child != null
            ? EdgeInsets.only(
                left:ScreenHelpers.isMobile ? 8 : 12,
                right:ScreenHelpers.isMobile ? 8 : 12,
                top:ScreenHelpers.isMobile ? 1 : 3,
                bottom:ScreenHelpers.isMobile ? 1 : 5)
            : isIcon
                ? EdgeInsets.only(
                    left:ScreenHelpers.isMobile ? 10 : 15,
                    right:ScreenHelpers.isMobile ? 10 : 15,
                  )
                : isMobile
                    ? const EdgeInsets.all(10)
                    : const EdgeInsets.only(left: 42, right: 42, top: 5, bottom: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              isSelected ? const Color(0xFF5D9DD4) : Colors.transparent,
              isSelected ? const Color(0xFF242982) : Colors.transparent
            ],
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: child ?? (isIcon
                ? Icon(
                    icon,
                    color: Colors.white,
                    size:ScreenHelpers.isMobile ? 16 : 32,
                  )
                : isSvg
                    ? SvgPicture.asset(
                        'assets/svgs/$imageName',
                      )
                    : Image.asset(
                        'assets/static/$imageName',
                      )),
      ),
    );
  }
}
