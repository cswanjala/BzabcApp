import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class AddCourseLayoutWidget extends AppWidgetState {
  const AddCourseLayoutWidget({
    super.key,
    required this.assigned,
  });
  final List<Assigned> assigned;
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      // height: double.infinity,
      // width: double.infinity,
      padding: EdgeInsets.only(top:ScreenHelpers.isMobile ? 0 : 8),
      child: GridView.builder(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(0),
        shrinkWrap: true,
        itemCount: 6,
        scrollDirection: Axis.vertical,
        itemBuilder: (_, index) {
          return Stack(
            alignment: Alignment.topLeft,
            children: [
              Container(
                margin: EdgeInsets.symmetric(
                    // vertical:ScreenHelpers.isMobile ? 0 : 10,
                    horizontal:ScreenHelpers.isMobile ? 0 : 4),
                padding: const EdgeInsets.all(1.3),
                child: DottedBorder(
                  color: ThemeColor.greenColor,
                  strokeWidth: 1,
                  dashPattern: const [6, 6],
                  radius: const Radius.circular(10),
                  strokeCap: StrokeCap.square,
                  borderType: BorderType.RRect,
                  child: Center(
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: index == 0
                                ? [
                                    AppColors.colorAccent,
                                    AppColors.colorAccent,
                                  ]
                                : [
                                    ThemeColor.greyGradientColorThird,
                                    ThemeColor.greyGradientColorSecond
                                  ],
                          ),
                          borderRadius: const BorderRadius.all(Radius.circular(50))),
                      child: const Center(
                        child: Text(
                          '+',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 25),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              index < 3
                  ? const SizedBox()
                  : Positioned(
                      right: 10,
                      bottom:ScreenHelpers.isMobile ? 4.2.h : 4.2.h,
                      child: Container(
                        width: 95,
                        height: 2.5.h,
                        decoration: BoxDecoration(
                          color: ThemeColor.redColor,
                          borderRadius: BorderRadius.all(
                            Radius.circular(isMobile ? 1.5 : 3),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            AppStrings.getPremium.tr.toUpperCase(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize:ScreenHelpers.isMobile ? 14.sp : 11.2.sp,
                              fontWeight: FontWeight.normal,
                              fontFamily: ThemeStyle.arialFontFamily,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      // top:ScreenHelpers.isMobile ? 4.2.h : 4.5.h,
                    ),
            ],
          );
        },
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio:ScreenHelpers.isMobile ? 2.57 / 3.3 : 2.35 / 2.91,
          crossAxisSpacing: 20.0,
          mainAxisSpacing:ScreenHelpers.isMobile ? 15 : 21.0,
        ),
      ),
    );
  }
}
