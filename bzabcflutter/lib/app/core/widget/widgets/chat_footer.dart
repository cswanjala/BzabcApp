import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class SendMessagesFooter extends StatelessWidget {
  final Color darkColor;
  final Color lightColor;
  final Function() onTap;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  const SendMessagesFooter({
    super.key,
    required this.darkColor,
    required this.lightColor,
    required this.onTap,
    this.controller,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: darkColor, width: 1),
        borderRadius: const BorderRadius.all(
          Radius.circular(15),
        ),
      ),
      margin: EdgeInsets.only(
          bottom: ScreenHelpers.isMobile ? 5 : 20,
          right: ScreenHelpers.isMobile ? 10 : 25,
          top: ScreenHelpers.isMobile ? 5 : 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.only(right: 30),
              decoration: BoxDecoration(
                color: darkColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              height: ScreenHelpers.isMobile ? 18 : 27,
            ),
            FormInputFieldContainer(
              focusNode: focusNode,
              controller: controller,
              borderColor: const Color(0xff8B8B8B).withOpacity(0.2),
              backgroundColor:
                  AppColors.greyprogressBar2Color.withOpacity(0.2),
              borderWidth: 0,
              borderRadius: 0,
              underlineBorder: false,
              labelTextStyle: ThemeStyle.subheadingStyle,
              floatingLabelBehavior: FloatingLabelBehavior.never,
              textStyle:
                  ThemeStyle.subheadingStyle.copyWith(color: Colors.black),
              textAlign: TextAlign.center,
              onFieldSubmitted: (value) {},
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.text,
              hintText: 'Write a message...',
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: ScreenHelpers.isMobile ? 10 : 5),
              // suffixIcon: Builder(builder: (c) {
              //   return Obx(
              //     () => controller.msgErrorText.value.isNotEmpty
              //         ? InkWell(
              //             child: Icon(
              //               Icons.error,
              //               color: Colors.redAccent,
              //               size: 22,
              //             ),
              //             onTap: () {
              //               controller.showToolTip(
              //                 c,
              //                 controller.msgErrorText.value,
              //               );
              //             },
              //           )
              //         : Container(width: 0, height: 0),
              //   );
              // }),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
              child: Container(
                padding: const EdgeInsets.only(right: 30),
                decoration: BoxDecoration(
                  color: lightColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                ),
                height: ScreenHelpers.isMobile ? 35 : 27,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 1.5),
                      child: Icon(
                        Icons.attach_file,
                        color: darkColor,
                        size: ScreenHelpers.isMobile ? 25 : 22.0,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      height: ScreenHelpers.isMobile ? 20 : 27,
                      decoration: BoxDecoration(
                          border: Border(
                              right: BorderSide(color: darkColor, width: 1))),
                    ),
                    InkWell(
                      onTap: onTap,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 1),
                        child: Icon(
                          Icons.send,
                          color: darkColor,
                          size: ScreenHelpers.isMobile ? 25 : 22.0,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
