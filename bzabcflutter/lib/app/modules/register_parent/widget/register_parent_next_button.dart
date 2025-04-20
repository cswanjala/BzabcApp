import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterParentNextButton extends AppWidgetState {
<<<<<<< HEAD
  const RegisterParentNextButton(this.nextOnClick, {Key? key}) : super(key: key);
=======
  const RegisterParentNextButton(this.nextOnClick, {super.key});
>>>>>>> review
  final Function() nextOnClick;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return ButtonWidget(
      buttonText: AppStrings.next.tr,
      onTap: nextOnClick,
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return ButtonWidget(
      buttonText: AppStrings.next.tr,
      onTap: nextOnClick,
      marginTab: EdgeInsets.only(
        top: 4.5.w,
      ),
      fontSizeTab: 2.3.w,
      borderRadiusTab: 0.5.w,
    );
  }
}
