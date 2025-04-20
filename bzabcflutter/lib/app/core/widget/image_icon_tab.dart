import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:screen_layout/screen_layout.dart';

class ImageIconTab extends AppWidgetState {
  final bool isSvg;
  final String imageName;
  final bool isSelected;
  final Function onTap;

  const ImageIconTab({
    super.key,
    required this.isSvg,
    required this.imageName,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context,
      DeviceUtils deviceUtils,
      ) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              isSelected ? const Color(0xff242982) : Colors.transparent,
              isSelected ? const Color(0xff5d9dd4) : Colors.transparent,
            ],
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.symmetric(
          horizontal: ScreenHelpers.isMobile ? 5 : 20,
          vertical: ScreenHelpers.isMobile ? 5 : 10,
        ),
        child: isSvg
            ? SvgPicture.asset(
          imageName,
          fit: BoxFit.contain,
        )
            : Image.asset(
          imageName,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
