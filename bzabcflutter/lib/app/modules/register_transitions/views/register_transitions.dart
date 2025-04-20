import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/modules/register_transitions/controllers/register_transitions_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';

class RegisterTransitions extends BaseView<RegisterTransitionsController> {
  RegisterTransitions({super.key});

  @override
  Widget body(BuildContext context) {
    double topPadding = MediaQuery.of(context).padding.top;
    double defaultPadding = ThemeHelper.regularSpace;
    double verticalPadding = 0;
    double mainAxisSpacing = 20;
    if (isMobile) {
      verticalPadding = 30;
      defaultPadding = 90;
      mainAxisSpacing = 20;
    } else {
      verticalPadding = 50;
      defaultPadding = 140;
      mainAxisSpacing = 60;
    }

    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: verticalPadding, horizontal: defaultPadding),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent:
              (100.h - topPadding - (mainAxisSpacing + (2 * verticalPadding))) /
                  2,
          crossAxisSpacing: ScreenHelpers.isMobile ? 80 : 100,
          mainAxisSpacing: mainAxisSpacing,
        ),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.getStepText().length,
        itemBuilder: (BuildContext ctx, index) {
          return Column(
            children: [
              Expanded(
                child: Obx(
                  () => AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(10),
<<<<<<< HEAD
=======
                    // color: (controller.isActiveIndex.value - 1) > index
                    //     ? ThemeColor.greenColor
                    //     : controller.isActiveIndex.value == index + 1
                    //         ? ThemeColor.yellowFFCFColor
                    //         : ThemeColor.blueColor,
                    decoration: BoxDecoration(
                      color: (controller.isActiveIndex.value - 1) > index
                          ? ThemeColor.greenColor
                          : controller.isActiveIndex == index + 1
                              ? ThemeColor.yellowFFCFColor
                              : ThemeColor.blueColor,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: ThemeColor.skyBlueColor,
                      ),
                    ),
>>>>>>> review
                    child: Stack(
                      children: [
                        Container(
                          alignment: isMobile
                              ? Alignment.centerRight
                              : Alignment.center,
                          height: ScreenHelpers.isMobile ? 73 : double.infinity,
                          width: double.infinity,
                          // margin:
                          //     EdgeInsets.symmetric(vertical:ScreenHelpers.isMobile ? 10 : 0),
                          child: SvgPicture.asset(
                            'assets/svgs/${controller.getStepImage()[index + 1]}',
                            fit: BoxFit.contain,
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 600),
                            padding: const EdgeInsets.only(top: 4),
                            height: ScreenHelpers.isMobile ? 35 : 60,
                            width: ScreenHelpers.isMobile ? 35 : 60,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: (controller.isActiveIndex.value - 1) >
                                      index
                                  ? const Color(0xffAFD970) //ThemeColor.greenColor
                                  : controller.isActiveIndex == index + 1
                                      ? ThemeColor.yellowColor
                                      : ThemeColor.skyBlueColor,
                            ),
                            child: Center(
                              child: Text(
                                "${index + 1}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize:
                                      ScreenHelpers.isMobile ? 3.5.w : 4.w,
                                  height: 1.2,
                                  fontFamily: ThemeStyle.luckiestGuyFontFamily,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
<<<<<<< HEAD
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: (controller.isActiveIndex.value - 1) >
                                      index
                                  ? const Color(0xffAFD970) //ThemeColor.greenColor
                                  : controller.isActiveIndex == index + 1
                                      ? ThemeColor.yellowColor
                                      : ThemeColor.skyBlueColor,
                            ),
=======
>>>>>>> review
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                alignment: Alignment.center,
                child: CustomTextStyles(
                  text: controller.getStepText()[index + 1]!,
                  textColor: Colors.white,
                  fontSize: ScreenHelpers.isMobile ? 2.0.w : 2.3.w,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return false;
  }
}
