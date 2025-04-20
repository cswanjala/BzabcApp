import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class CheckButton extends StatefulWidget {
  final bool isChecked;
  final Function(bool checked) onPressed;
  final String title;
  const CheckButton(
      {super.key,
      required this.onPressed,
      this.isChecked = false,
      required this.title});

  @override
  State<CheckButton> createState() => _CheckButtonState();
}

class _CheckButtonState extends AppScreenState<CheckButton> {
  late bool isChecked;

  @override
  void initState() {
    isChecked = widget.isChecked;
    super.initState();
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        setState(() {
          isChecked = !isChecked;
        });

        widget.onPressed(isChecked);
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AnimatedContainer(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(ThemeHelper.tinySpace),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1.5),
              color: isChecked ? const Color(0xFFFDA52A) : Colors.transparent,
              borderRadius: const BorderRadius.all(
                Radius.circular(6),
              ),
            ),
            duration: const Duration(milliseconds: 100),
            child: Icon(
              Icons.done,
              color: isChecked ? ThemeColor.whiteColor : Colors.white,
              size: ScreenHelpers.isMobile ? 18 : 20,
            ),
          ),
          isMobile
              ? SizedBox(width: 1.2.w)
              : ThemeHelper.horizontalSpaceMediumX,
          ThemeText.headingFour2(
            widget.title,
            color: Colors.white,
            fontWeight: FontWeight.w400,
            fontSize: ScreenHelpers.isMobile ? 18 : 20,
          ),
        ],
      ),
    );
  }
}
