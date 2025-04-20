// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/widgets/colored_container.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';


class AppScreenHeader extends AppWidgetState {
  bool isLoggedIn;
  bool onlyLogo;
  AppScreenHeader({required this.isLoggedIn, required this.onlyLogo, super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return isLoggedIn
        ? Container(
            height: double.infinity,
            width: double.infinity,
            color: const Color(0xFF051458),
            child: Column(
              children: [
                ThemeHelper.verticalSpaceMedium,
                Visibility(
                  visible: !onlyLogo,
                  child: Expanded(
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              backgroundImage: const AssetImage(Images.user),
                              radius:ScreenHelpers.isMobile ? 40 : 60,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Image.asset(
                                Images.editIcon,
                                scale:ScreenHelpers.isMobile ? 4 : 2,
                              ),
                            ),
                          ],
                        ),
                        ThemeHelper.horizontalSpaceSmall,
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ThemeText.subheading("Mary joe Hilton",
                                color: Colors.white),
                            ThemeText.caption(
                              "mary@gmail.com",
                              color: Colors.white,
                            ),
                            ThemeText.subheading("Mom", color: Colors.white),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                ThemeHelper.verticalSpaceMedium,
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Image.asset(
                      Images.logo,
                      height:ScreenHelpers.isMobile ? 60 : 100,
                      alignment: Alignment.topCenter,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                !onlyLogo
                    ? Container(
                        alignment: Alignment.bottomCenter,
                        child: const Icon(
                          Icons.logout_rounded,
                          color: Color(0xff00A0F1),
                          size: 50,
                        ),
                      )
                    : Expanded(
                        flex: 3,
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Image.asset(
                            Images.ipadIcon,
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                          ),
                        ),
                      ),
              ],
            ),
          )
        : Container(
            height: double.infinity,
            width: double.infinity,
            color: const Color(0xFF051458),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ThemeHelper.verticalSpaceLarge,
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Image.asset(
                      Images.logo,
                      height: 50,
                      alignment: Alignment.topCenter,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                ThemeHelper.verticalSpaceMedium,
                ColoredContainer(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  color: const Color(0xFFDD954D),
                  borderRadius: 2,
                  child: ThemeText.subheading(AppStrings.moreInfo.tr,
                      color: Colors.white, fontWeight: FontWeight.w600),
                ),
                ThemeHelper.verticalSpaceMedium,
                Expanded(
                  flex: 3,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Image.asset(
                      Images.ipadIcon,
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                    ),
                  ),
                ),
                ThemeHelper.verticalSpaceLarge,
              ],
            ),
          );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return isLoggedIn
        ? Container(
            height: double.infinity,
            width: double.infinity,
            color: const Color(0xFF051458),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ThemeHelper.horizontalSpaceMedium,
                Visibility(
                  visible: !onlyLogo,
                  child: Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              const CircleAvatar(
                                backgroundImage: AssetImage(Images.user),
                                radius: 60,
                              ),
                              Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Image.asset(
                                    Images.editIcon,
                                    scale: 2,
                                  ))
                            ],
                          ),
                          ThemeHelper.horizontalSpaceSmall,
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ThemeText.subheading("Mary joe Hilton",
                                  color: Colors.white),
                              ThemeText.caption(
                                "mary@gmail.com",
                                color: Colors.white,
                              ),
                              ThemeText.subheading("Mom", color: Colors.white),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                ThemeHelper.horizontalSpaceLarge,
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Image.asset(
                      Images.logo,
                      height: 100,
                      alignment: Alignment.topCenter,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                ThemeHelper.horizontalSpaceMedium,
                Visibility(
                  visible: !onlyLogo,
                  child: Expanded(
                    child: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 10),
                      child: const Icon(
                        Icons.logout_rounded,
                        color: Color(0xff00A0F1),
                        size: 80,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Container(
            height: double.infinity,
            width: double.infinity,
            color: const Color(0xFF051458),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ThemeHelper.horizontalSpaceLarge,
                Expanded(
                  child: Image.asset(
                    Images.logo,
                    height: 56,
                    fit: BoxFit.contain,
                    alignment: Alignment.centerLeft,
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Image.asset(
                      Images.mobIcon,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    alignment: Alignment.centerRight,
                    child: ColoredContainer(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 4,
                      ),
                      color: const Color(0xFFDD954D),
                      borderRadius: 2,
                      child: ThemeText.subheading(AppStrings.moreInfo.tr,
                          color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                ThemeHelper.horizontalSpaceLarge,
              ],
            ),
          );
  }
}
