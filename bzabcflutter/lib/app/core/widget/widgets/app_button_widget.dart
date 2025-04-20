import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class AppButtonWidget extends AppWidgetState {
  final String buttonText;
  final Color colors;
  final Function() onTap;

  const AppButtonWidget(
      {required this.buttonText,
      required this.onTap,
      this.colors = const Color(0xFFFFA606),
      super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onTap();
      },
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 10, right: 10, top: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: colors,
            ),
            child: Center(
              child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: 17.7.sp,
                  color: const Color(0xFFffffff),
                  fontFamily: 'montserrat_medium',
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
