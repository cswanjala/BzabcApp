import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:flutter/material.dart';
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
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFD7D6E6),
      ),
      padding: EdgeInsets.only(
        top: ScreenHelpers.isSmallMobile ? 30.0 : 15.0,
        right: 12,
        left: 12,
        bottom: 5.0,
      ),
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
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                child: Center(
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(
                      top: ScreenHelpers.isMobile ? 2.5.h : 3.h,
                      bottom: ScreenHelpers.isMobile ? 2.5.h : 3.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(isMobile ? 1.5 : 3),
                      ),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: ScreenHelpers.isMobile ? 2 : 4,
                        horizontal: ScreenHelpers.isMobile ? 10 : 25,
                      ),
                      margin: EdgeInsets.all(
                        ScreenHelpers.isMobile ? 3 : 8,
                      ),
                      decoration: BoxDecoration(
                        color: index == 0
                            ? AppColors.colorAccent
                            : ThemeColor.purpleDarkGradient,
                        borderRadius: BorderRadius.all(
                            Radius.circular(ScreenHelpers.isMobile ? 8 : 12)),
                      ),
                      child: Text(
                        // '${allCoursesFromWidget[index].target}',
                        index == 0 ? 'FREE' : 'PREMIUM',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: index > 0 ? Colors.white : Colors.black,
                            fontSize:
                                ScreenHelpers.isMobile ? 11.5.sp : 12.5.sp),
                      ),
                    ),
                  ),

                  // Container(
                  //   height: 30,
                  //   width: 30,
                  //   decoration: BoxDecoration(
                  //       gradient: LinearGradient(
                  //         begin: Alignment.topCenter,
                  //         end: Alignment.bottomCenter,
                  //         colors: index == 0
                  //             ? [
                  //                 ThemeColor.purpleDarkGradient,
                  //                 ThemeColor.purpleLightGradient
                  //               ]
                  //             : [
                  //                 ThemeColor.greyGradientColorThird,
                  //                 ThemeColor.greyGradientColorSecond
                  //               ],
                  //       ),
                  //       borderRadius: BorderRadius.all(Radius.circular(50))),
                  //   child: Center(
                  //     child: Text(
                  //       index < 1
                  //           ? AppStrings.free.tr.toUpperCase()
                  //           : AppStrings.premium.tr.toUpperCase(),
                  //       style: TextStyle(
                  //           color: Colors.white,
                  //           fontWeight: FontWeight.bold,
                  //           fontSize: 25),
                  //     ),
                  //   ),
                  // ),
                ),
              ),
              // index < 1
              //     ? SizedBox()
              //     : Align(
              //         child: Container(
              //           alignment: Alignment.center,
              //           padding: EdgeInsets.only(
              //             top: ScreenHelpers.isMobile ? 4.2.h : 4.5.h,
              //           ),
              //           child: Text(
              //             AppStrings.premium.tr.toUpperCase(),
              //             style: TextStyle(
              //               color: ThemeColor.purpleDarkGradient,
              //               fontSize: ScreenHelpers.isMobile ? 14.sp : 20,
              //               fontWeight: FontWeight.normal,
              //               fontFamily: ThemeStyle.arialFontFamily,
              //             ),
              //             textAlign: TextAlign.center,
              //           ),
              //           // height: 2.5.h,
              //           decoration: BoxDecoration(
              //               borderRadius: BorderRadius.all(
              //                   Radius.circular(isMobile ? 1.5 : 3),),),
              //         ),
              //         alignment: Alignment.topCenter,
              //       ),
            ],
          );
        },
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2.0 / 3.0,
          crossAxisSpacing: ScreenHelpers.isSmallMobile ? 10 : 20.0,
          mainAxisSpacing: ScreenHelpers.isSmallMobile ? 25 : 20.0,
        ),
      ),
    );
  }
}
