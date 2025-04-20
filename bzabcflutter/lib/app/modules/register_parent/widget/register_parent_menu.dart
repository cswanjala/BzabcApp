import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/core/widget/widgets/quickstart_register_heading.dart';
import 'package:bzabcflutter/app/core/widget/widgets/quickstart_steps_widget.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/border_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterParentMenu extends StatefulWidget {
  const RegisterParentMenu({super.key});

  @override
  State<RegisterParentMenu> createState() => _RegisterParentMenuState();
}

class _RegisterParentMenuState extends AppScreenState<RegisterParentMenu> {
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  ScrollController scrollController = ScrollController();
  double topPadding = ThemeHelper.tiniestSpace;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    scrollController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    if (isMobile) {
      if (deviceUtils.screenSize.height > 378) {
        topPadding = (deviceUtils.screenSize.height - 378) / 2;
      }
    } else {
      topPadding = ThemeHelper.largeSpace;
    }
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFF444B78),
      body: Container(
        height: MediaQuery.of(context).size.height -
            (MediaQuery.of(context).padding.bottom > 0
                ? MediaQuery.of(context).padding.bottom
                : 15),
        margin: const EdgeInsets.only(
            // bottom: MediaQuery.of(context).padding.bottom > 0 ? MediaQuery.of(context).padding.bottom : 15,
            ),
        color: const Color(0xFF444B78),
        child: BorderContainer(
          borderWidth: 0,
          margin: EdgeInsets.symmetric(
              horizontal: topPadding, vertical: topPadding),
          padding: EdgeInsets.symmetric(
            horizontal: topPadding,
          ),
          backgroundColor: Colors.white,
          borderRadius: ScreenHelpers.isMobile ? 15 : 35,
          child: Column(
            children: [
              const QuickstartRegisterHeading(),
              const QuickStartStepsWidget(
                isActiveIndex: 0,
                isVerticalList: false,
              ),
              isMobile
                  ? ThemeHelper.verticalSpaceMedium
                  : ThemeHelper.verticalSpaceLarge,
              FormInputFieldContainer(
                focusNode: emailFocusNode,
                controller: emailController,
                borderColor: const Color(0xFF1CBA62),
                underlineBorder: false,
                labelTextStyle: ThemeStyle.subheadingStyle
                    .copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                onFieldSubmitted: (value) {},
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                hintText: AppStrings.parentsEmail.tr,
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenHelpers.isMobile ? 12.5.w : 15.w),
              ),
              isMobile
                  ? ThemeHelper.verticalSpaceRegular
                  : ThemeHelper.verticalSpaceMedium,
              FormInputFieldContainer(
                focusNode: passwordFocusNode,
                controller: passwordController,
                borderColor: const Color(0xFF1CBA62),
                underlineBorder: false,
                labelTextStyle: ThemeStyle.subheadingStyle
                    .copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                onFieldSubmitted: (value) {},
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.emailAddress,
                hintText: AppStrings.chooseAPassword.tr,
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenHelpers.isMobile ? 12.5.w : 15.w),
              ),
              isMobile
                  ? ThemeHelper.verticalSpaceMedium
                  : ThemeHelper.verticalSpaceLarge,
              BorderedButton(
                width: ScreenHelpers.isMobile ? 30.w : 40.w,
                height: ScreenHelpers.isMobile ? 36 : 55,
                backgroundColor: ThemeColor.green00Color,
                borderWidth: 0,
                onTap: () {
                  Navigator.pushNamed(context, Routes.registerChild);
                },
                child: ThemeText.subheading(
                  AppStrings.next.tr,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
