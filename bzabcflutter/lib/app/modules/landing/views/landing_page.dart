import 'package:bzabcflutter/app/constants/app_constants.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/values/theme_widget_helper.dart';
import 'package:bzabcflutter/app/core/widget/custom_background.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:url_launcher/url_launcher.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  _LandingPageState createState() => _LandingPageState();
}

class _LandingPageState extends AppScreenState<LandingPage> {
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    FontSizer().init(context);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
<<<<<<< HEAD
        textScaler: const TextScaler.linear(1.0),
=======
        textScaleFactor: 1.0,
>>>>>>> review
      ),
      child: Scaffold(
        backgroundColor: AppColors.pageBackground,
        body: Stack(
          fit: StackFit.expand,
          children: [
            CustomBackground(
<<<<<<< HEAD
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
=======
              child: SizedBox.expand(
>>>>>>> review
                // color: Colors.pink,
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                alignment: Alignment.topLeft,
                                padding: const EdgeInsets.only(
                                  left: ThemeHelper.mediumSpace,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    ThemeHelper.verticalSpaceRegular,
                                    ThemeHelper.verticalSpaceExtraLarge,
                                    Image.asset(
                                      "assets/images/" +
                                          AppStrings.quickstartImage.tr,
                                      height: 35.0,
                                      fit: BoxFit.contain,
                                      alignment: Alignment.topLeft,
                                    ),
                                    ThemeHelper.emptyExpanded(),
                                    Expanded(
                                      flex: 8,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          quickstartInfoTab(
                                            1,
                                            AppStrings.registerParent.tr,
                                            showBackground: false,
                                          ),
                                          ThemeHelper.emptyExpanded(),
                                          quickstartInfoTab(
                                            2,
                                            AppStrings.registerLearner.tr,
                                            showBackground: false,
                                            isDisable: true,
                                          ),
                                          ThemeHelper.emptyExpanded(),
                                          quickstartInfoTab(
                                            3,
                                            AppStrings.chooseCourse.tr,
                                            showBackground: false,
                                            isDisable: true,
                                          ),
                                          ThemeHelper.emptyExpanded(),
                                          quickstartInfoTab(
                                            4,
                                            AppStrings.startLearning.tr,
                                            showBackground: false,
                                            isDisable: true,
                                          ),
                                          ThemeHelper.emptyExpanded(),
                                        ],
                                      ),
                                    ),
                                    ThemeHelper.emptyExpanded(flex: 1),
                                    // ThemeHelper.verticalSpaceLargeX,
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Stack(
                                children: [
                                  Container(
                                    alignment: Alignment.topCenter,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: ThemeHelper.regularSpace,
                                    ),
                                    child: Image.asset(
                                      Images.bzabcLogo,
                                      height: 100.0,
                                      fit: BoxFit.contain,
                                      alignment: Alignment.topCenter,
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.only(top: 75.0),
                                    child: Image.asset(
                                      Images.onboardingBackNew,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ThemeHelper.verticalSpaceRegular,
                                  ThemeHelper.verticalSpaceExtraLarge,
                                  Text(
                                    AppStrings.alreadyHaveAnAccount.tr,
                                    style: FontSizer.arialBold18White,
                                  ),
                                  BorderedButton(
                                    onTap: () {
                                      Get.toNamed(Routes.login);
                                    },
                                    height:
                                        ScreenHelpers.isMobile ? 5.9.w : 7.0.w,
                                    width: ScreenHelpers.isMobile
                                        ? 20.0.w
                                        : 24.5.w,
                                    backgroundColor: Colors.transparent,
                                    borderColor: Colors.transparent,
                                    child: ThemeText.body(
                                      AppStrings.signIn.tr,
                                      color: ThemeColor.yellowFFColor,
                                      fontWeight: FontWeight.w900,
                                      align: TextAlign.center,
                                      fontSize: 22,
                                    ),
                                  ),
                                  ThemeHelper.emptyExpanded(),
                                  RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize:
                                            ScreenHelpers.isMobile ? 17 : 24,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: ThemeStyle.arialFontFamily,
                                        color: Colors.white,
                                        height: 1.35,
                                      ),
                                      text: AppStrings.newString.tr,
                                      children: [
                                        TextSpan(
                                          text: AppStrings.account.tr,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        TextSpan(
                                          text: AppStrings.setUp.tr +
                                              '\n' +
                                              AppStrings.forFamilyLearning.tr,
                                        ),
                                      ],
                                    ),
                                  ),
                                  ThemeHelper.verticalSpaceRegular,
                                  ThemeWidgetHelper.greenButton(
                                    text: AppStrings.getStarted.tr,
                                    onTap: () {
                                      Get.toNamed(Routes.registerTransactions);
                                      // Get.toNamed(Routes.RegisterParent);
                                    },
                                    width:
                                        ScreenHelpers.isMobile ? 20.9.w : 30.w,
                                    height:
                                        ScreenHelpers.isMobile ? 48.hMob : null,
                                    fontSize: 23,
                                    fontFamily: ThemeStyle.arialFontFamily,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  ThemeHelper.verticalSpaceLarge,
                                  _privacyPolicy()
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            buildChangeLanguage(),
          ],
        ),
      ),
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          CustomBackground(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              //padding: EdgeInsets.only(bottom: 40),
              // color: Colors.pink,
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.only(bottom: 58),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      alignment: Alignment.topLeft,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: ThemeHelper.smallSpace,
                                          vertical: ThemeHelper.largePadding),
                                      child: Image.asset(
                                        Images.bzabcLogo,
                                        height: 80.0,
                                        fit: BoxFit.contain,
                                        alignment: Alignment.center,
                                      ),
                                    ),
                                    // ThemeHelper.verticalSpaceLargeX,
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: Image.asset(
                                          Images.onboardingBackNew,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    ThemeHelper.verticalSpaceTiny,
                                    CustomTextStyles(
                                      text: AppStrings.alreadyHaveAnAccount.tr,
                                      textColor: AppColors.white,
                                      fontSize: 22,
                                    ),
                                    BorderedButton(
                                      onTap: () {
                                        Get.toNamed(Routes.login);
                                      },
                                      // height: 7.0.w,
                                      width: 24.5.w,
                                      backgroundColor: Colors.transparent,
                                      borderColor: Colors.transparent,
                                      child: ThemeText.body(
                                        AppStrings.signIn.tr,
                                        color: ThemeColor.yellowFFColor,
                                        fontWeight: FontWeight.w900,
                                        align: TextAlign.center,
                                        fontSize: 30,
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          Expanded(
                            child: Container(
                              alignment: Alignment.center,
                              //padding: EdgeInsets.only(bottom: 25),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ThemeHelper.verticalSpaceLargeX,
                                  Image.asset(
                                    "assets/images/" +
                                        AppStrings.quickstartImage.tr,
                                    height: 85.0,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.topCenter,
                                  ),

                                  ThemeHelper.verticalSpaceRegular,
                                  Padding(
                                    padding: EdgeInsets.only(left: 5.w),
                                    child: quickstartInfoTab(
                                      1,
                                      AppStrings.registerParent.tr,
                                      isDisable: false,
                                    ),
                                  ),
                                  ThemeHelper.verticalSpaceRegular,
                                  Padding(
                                    padding: EdgeInsets.only(left: 5.w),
                                    child: quickstartInfoTab(
                                      2,
                                      AppStrings.registerLearner.tr,
                                    ),
                                  ),
                                  // ThemeHelper.emptyExpanded(),
                                  ThemeHelper.verticalSpaceRegular,
                                  Padding(
                                    padding: EdgeInsets.only(left: 5.w),
                                    child: quickstartInfoTab(
                                      3,
                                      AppStrings.chooseCourse.tr,
                                    ),
                                  ),
                                  // ThemeHelper.emptyExpanded(),
                                  ThemeHelper.verticalSpaceRegular,
                                  Padding(
                                    padding: EdgeInsets.only(left: 5.w),
                                    child: quickstartInfoTab(
                                      4,
                                      AppStrings.startLearning.tr,
                                    ),
                                  ),
                                  ThemeHelper.emptyExpanded(),
                                  RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontFamily: ThemeStyle.arialFontFamily,
                                        color: Colors.white,
                                        height: 1.35,
                                      ),
                                      text: AppStrings.newString.tr,
                                      children: [
                                        TextSpan(
                                          text: AppStrings.account.tr,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        TextSpan(
                                          text: AppStrings.setUp.tr,
                                        ),
                                      ],
                                    ),
                                  ),
                                  ThemeHelper.verticalSpaceSmaller,
                                  Text(
                                    AppStrings.forFamilyLearning.tr,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontFamily: ThemeStyle.arialFontFamily,
                                      color: Colors.white,
                                      height: 0.6,
                                    ),
                                  ),
                                  ThemeHelper.verticalSpaceMedium,

                                  ThemeWidgetHelper.greenButton(
                                      text: AppStrings.getStarted.tr,
                                      fontFamily: ThemeStyle.arialFontFamily,
                                      fontWeight: FontWeight.w700,
                                      onTap: () {
                                        Get.toNamed(Routes.registerTransactions,
                                            arguments: 1);
                                        // Get.toNamed(Routes.RegisterParent);
                                      },
                                      padding: EdgeInsets.symmetric(
                                        horizontal: ScreenHelpers.isMobile
                                            ? 5.wMob
                                            : 5.wTab,
                                        vertical: ScreenHelpers.isMobile
                                            ? 8.hMob
                                            : 10.hTab,
                                      ),
                                      width:
                                          ScreenHelpers.isMobile ? 15.w : 22.w,
                                      height: 8.h),
                                  Expanded(child: Container()),
                                  _privacyPolicy()
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          buildChangeLanguage(),
        ],
      ),
    );
  }

  Widget _privacyPolicy() {
    double fontSize = ScreenHelpers.isMobile ? 12 : 17;
    final textStyle = TextStyle(
        color: Colors.white,
        fontFamily: 'Arial',
        fontWeight: FontWeight.w400,
        fontSize: fontSize);

    return Padding(
      padding: EdgeInsets.only(bottom: ScreenHelpers.isMobile ? 16 : 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () => _launchInBrowser(AppConstants.termsLink),
            child: Text(
              AppStrings.termsOfUse.tr,
              style: textStyle,
            ),
          ),
          const SizedBox(width: 20),
          InkWell(
            onTap: () => _launchInBrowser(AppConstants.privacyLink),
            child: Text(
              AppStrings.privacyPolicy.tr,
              style: textStyle,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildChangeLanguage() {
    var lang = Get.locale?.languageCode;
    switch (lang) {
      case "fr":
        lang = "Français";
        break;
      case "es":
        lang = "Español";
        break;
      case "pt":
        lang = "Português";
        break;
      case "hi":
        lang = "हिंदी";
        break;
      case "ar":
        lang = "عربي";
        break;
      case "zh":
        lang = "中國傳統的";
        break;
      case "zh_hans":
        lang = "简体中文";
        break;
      case "ko":
        lang = "한국어";
        break;
      default:
        lang = "English";
        break;
    }

    double fontSize = ScreenHelpers.isMobile ? 12 : 17;
    return Align(
      alignment: Alignment.bottomLeft,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(
          bottom: ScreenHelpers.isMobile ? 25 : 35,
          left: ScreenHelpers.isMobile ? 25 : 35,
        ),
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(
              Icons.public,
              color: Colors.white.withOpacity(0.5),
            ),
            buildLanguageText(lang, fontSize, isActive: false),
          ],
        ),
      ),
    );
  }

  Widget buildLanguageText(String text, double fontSize,
      {bool isActive = false}) {
    return Container(
      margin: EdgeInsets.only(
          left: ScreenHelpers.isMobile ? 5 : 10,
          right: ScreenHelpers.isMobile ? 5 : 10),
      child: Text(
        text,
        style: TextStyle(
            color: isActive ? Colors.white : Colors.white.withOpacity(0.5),
            fontSize: fontSize),
      ),
    );
  }

  quickstartInfoTab(int number, String text,
      {bool showBackground = false, bool isDisable = true}) {
    return BorderedButton(
      width: ScreenHelpers.isMobile ? 26.w : null,
      height: ScreenHelpers.isMobile ? 30 : 75,
      backgroundColor: showBackground
          ? AppColors.white.withOpacity(.25)
          : Colors.transparent,
      borderColor: Colors.transparent,
      borderWidth: 0,
      borderRadius: 8,
      margin: EdgeInsets.symmetric(
        horizontal: ScreenHelpers.isMobile ? 0 : 60,
      ),
      onTap: () {},
      child: Row(
        children: [
          isMobile
              ? SizedBox(width: showBackground ? 1.3.w : 0)
              : ThemeHelper.horizontalSpaceSmall,
          Container(
            padding: const EdgeInsets.only(top: 4),
            height: ScreenHelpers.isMobile ? 30 : 65,
            width: ScreenHelpers.isMobile ? 30 : 65,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ThemeColor.skyBlueColor,
            ),
            child: Center(
              child: Text(
                "$number",
                style: TextStyle(
                  color:
                      isDisable ? Colors.white.withOpacity(0.5) : Colors.white,
                  fontSize: ScreenHelpers.isMobile ? 18.5.sp : 18.sp,
                  height: 1.2,
                  fontFamily: ThemeStyle.luckiestGuyFontFamily,
                ),
                textAlign: TextAlign.center,
              ),
            ),
<<<<<<< HEAD
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ThemeColor.skyBlueColor,
            ),
=======
>>>>>>> review
          ),
          ScreenHelpers.isMobile
              ? SizedBox(width: 1.1.w)
              : ThemeHelper.horizontalSpaceMedium,
          CustomTextStyles(
            text: text,
            textColor:
                isDisable ? Colors.white.withOpacity(0.5) : AppColors.white,
            fontSize: ScreenHelpers.isMobile ? 2.3.w : 19.sp,
          ),
          // ThemeHelper.horizontalSpaceSmall,
        ],
      ),
    );
  }

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
<<<<<<< HEAD


=======
>>>>>>> review
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width, size.height * .6);
    path_0.lineTo(size.width, 0);
    path_0.lineTo(size.width * 0.5, 0);
    path_0.cubicTo(size.width * 0.5, 0, size.width * .742, size.height * 0.135,
        size.width * .689, size.height * 0.309);
    path_0.cubicTo(size.width * 0.65, size.height * 0.432, size.width * 0.7,
        size.height * 0.521, size.width * 0.82, size.height * 0.521);
    path_0.quadraticBezierTo(
      size.width * 0.87,
      size.height * .519,
      size.width * 0.882,
      size.height * .519,
    );
    path_0.cubicTo(size.width * 0.936, size.height * .519, size.width * 0.97,
        size.height * .55, size.width, size.height * .6);

<<<<<<< HEAD
    Paint paint0fill = Paint()..style = PaintingStyle.fill;
    paint0fill.color = const Color(0xff5d9dd4).withOpacity(1.0);
    canvas.drawPath(path_0, paint0fill);
=======
    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = const Color(0xff5d9dd4).withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);
>>>>>>> review
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
<<<<<<< HEAD

=======
>>>>>>> review
