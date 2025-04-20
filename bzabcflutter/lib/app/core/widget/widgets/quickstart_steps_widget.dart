import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class QuickStartStepsWidget extends StatefulWidget {
  final int isActiveIndex;
  final bool isVerticalList;
  final EdgeInsetsGeometry? padding;

  const QuickStartStepsWidget({
    super.key,
    this.isActiveIndex = 0,
    this.isVerticalList = true,
    this.padding,
  });

  @override
  State<QuickStartStepsWidget> createState() => _QuickStartStepsWidgetState();
}

class _QuickStartStepsWidgetState
    extends AppScreenState<QuickStartStepsWidget> {
  int isActiveIndex = 0;

  @override
  void initState() {
    super.initState();
    setActiveIndexValue();
  }

  setActiveIndexValue() {
    if (!mounted) return;
    setState(() {
      isActiveIndex = widget.isActiveIndex - 1;
    });

    Future.delayed(const Duration(milliseconds: 300)).then((value) {
      if (!mounted) return;
      setState(() {
        isActiveIndex = widget.isActiveIndex;
      });
    });
  }

  List<Widget> getStepsItems() {
    List<Widget> listWidget = [];

    bool isLargeMobile = 100.w > 860;
    for (int i = 0; i < 4; i++) {
      List<Widget> quickStartStepsList = [
        ResponsiveRowColumn(
          columnCrossAxisAlignment: CrossAxisAlignment.center,
          layout: isMobile
              ? ResponsiveRowColumnType.ROW
              : ResponsiveRowColumnType.COLUMN,
          children: [
            ResponsiveRowColumnItem(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                padding: const EdgeInsets.only(top: 4),
                height: ScreenHelpers.isMobile ? 30 : 60,
                width: ScreenHelpers.isMobile ? 30 : 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (isActiveIndex - 1) > i
                      ? ThemeColor.greenColor
                      : isActiveIndex == i + 1
                          ? ThemeColor.orangeColor
                          : ThemeColor.blueColor,
                ),
                child: Center(
                  child: Text(
                    "${i + 1}",
                    style: TextStyle(
                      color: isMobile
                          ? isActiveIndex == i + 1
                              ? Colors.white
                              : Colors.white.withOpacity(0.5)
                          : Colors.white,
                      fontSize: ScreenHelpers.isMobile ? 2.3.w : 2.w,
                      height: 1.2,
                      fontFamily: ThemeStyle.luckiestGuyFontFamily,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            isMobile && isLargeMobile
                ? ResponsiveRowColumnItem(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      margin:
                          EdgeInsets.only(left: ScreenHelpers.isMobile ? 6 : 0),
                      alignment: Alignment.center,
                      child: Text(
                        getStepText()[i + 1]!,
                        style: TextStyle(
                            color: isMobile
                                ? isActiveIndex == i + 1
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.5)
                                : Colors.white,
                            fontSize: ScreenHelpers.isMobile ? 2.0.w : 14,
                            fontFamily: ThemeStyle.arialFontFamily,
                            fontWeight: FontWeight.w100,
                            height: 1.2),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ResponsiveRowColumnItem(child: Container()),
          ],
<<<<<<< HEAD
          layout: isMobile
              ? ResponsiveRowColumnType.row
              : ResponsiveRowColumnType.column,
=======
>>>>>>> review
        ),
        isMobile
            ? Container()
            : i != 4
                ? Expanded(
                    child: ResponsiveRowColumn(
                      layout: isMobile
                          ? ResponsiveRowColumnType.ROW
                          : ResponsiveRowColumnType.COLUMN,
                      children: [
                        ResponsiveRowColumnItem(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 600),
                            width: ScreenHelpers.isMobile ? 4 : double.infinity,
                            height:
                                ScreenHelpers.isMobile ? double.infinity : 4,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              color: (isActiveIndex - 1) > i
                                  ? ThemeColor.greenColor
                                  : isActiveIndex == i + 1
                                      ? ThemeColor.orangeColor
                                      : ThemeColor.blueColor,
                            ),
                          ),
                        ),
                        // ResponsiveRowColumnItem(
                        //   child: Container(
                        //     margin: EdgeInsets.only(left: 10),
                        //     width: 60,
                        //     height:ScreenHelpers.isMobile ? 40 : 60,
                        //   ),
                        // ),
                      ],
<<<<<<< HEAD
                      layout: isMobile
                          ? ResponsiveRowColumnType.row
                          : ResponsiveRowColumnType.column,
=======
>>>>>>> review
                    ),
                  )
                : Container(),
        // ThemeHelper.horizontalSpaceMedium,
      ];

      listWidget.add(
          // i != 3
          //     ?
          Expanded(
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: quickStartStepsList,
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: quickStartStepsList,
              ),
      )
          // : isMobile
          //     ? Column(
          //         crossAxisAlignment: CrossAxisAlignment.center,
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: quickStartStepsList,
          //       )
          //     : Row(
          //         crossAxisAlignment: CrossAxisAlignment.center,
          //         mainAxisAlignment: MainAxisAlignment.start,
          //         children: quickStartStepsList,
          //       ),
          );
    }

    return listWidget;
  }

  Map<int, String> getStepText() => {
        1: AppStrings.registerParent.tr,
        2: AppStrings.registerLearner.tr,
        3: AppStrings.chooseCourse.tr,
        4: AppStrings.startLearning.tr
      };

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    double defaultPadding = ThemeHelper.regularSpace;
    bool isLargeMobile = 100.w > 860;
    if (widget.isVerticalList) {
      if (isMobile) {
        defaultPadding = ThemeHelper.mediumSpace;
      } else {
        defaultPadding = ThemeHelper.mediumSpace;
      }
    } else {
      if (isMobile) {
        defaultPadding = ThemeHelper.smallSpace;
      } else {
        defaultPadding = ThemeHelper.mediumXSpace;
      }
    }

    return Padding(
      padding: widget.padding != null
          ? widget.padding!
          : EdgeInsets.symmetric(
              vertical: ScreenHelpers.isMobile ? 0 : defaultPadding,
              horizontal: ScreenHelpers.isMobile ? 0 : defaultPadding),
      child: isMobile
          ? Container(
              height: double.infinity,
              alignment: Alignment.topLeft,
              color: AppColors.appBarColor,
              padding: EdgeInsets.symmetric(
                  vertical: defaultPadding, horizontal: defaultPadding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  ThemeHelper.verticalSpaceMedium,
                  Container(
                    alignment: Alignment.topLeft,
                    child: Image.asset(
                      Images.bzabcLogo,
                      height: isLargeMobile ? 35.0 : 28,
                      fit: BoxFit.contain,
                      alignment: Alignment.topLeft,
                    ),
                  ),
                  ThemeHelper.verticalSpaceMediumX,
                  // Text(
                  //   AppStrings.quickstart.tr,
                  //   style: TextStyle(
                  //     fontSize: ScreenHelpers.isMobile ? 20 : 50,
                  //     color: Colors.white,
                  //     fontFamily: ThemeStyle.arialFontFamily,
                  //     fontWeight: FontWeight.w400,
                  //   ),
                  // ),
                  Image.asset(
                    "assets/images/" + AppStrings.quickstartImage.tr,
                    height: isLargeMobile ? 8.212.h : 6.h,
                    fit: BoxFit.contain,
                    alignment: Alignment.topLeft,
                  ),
                  ThemeHelper.verticalSpaceLargeX,
                  ThemeHelper.horizontalSpaceSmall,
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: getStepsItems(),
                    ),
                  ),
                  ThemeHelper.verticalSpaceRegular,
                ],
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: getStepsItems(),
            ),
    );
  }
}
