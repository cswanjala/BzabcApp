import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'register_picture_layout.dart';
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
import 'package:screen_layout/screen_layout.dart';

class RegisterChildMenu extends StatefulWidget {
  const RegisterChildMenu({super.key});

  @override
  State<RegisterChildMenu> createState() => _RegisterChildMenuState();
}

class _RegisterChildMenuState extends AppScreenState<RegisterChildMenu> {
  FocusNode nameNode = FocusNode();
  FocusNode ageNode = FocusNode();
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  ScrollController scrollController = ScrollController();
  String? name;
  String? age;
  late double topPadding;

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

    return SingleChildScrollView(
      child: Container(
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const QuickstartRegisterHeading(),
              const QuickStartStepsWidget(
                isActiveIndex: 1,
                isVerticalList: false,
              ),
              Container(
                margin: const EdgeInsets.only(
                  top: 30,
                  left: 15,
                  right: 15,
                ),
                child: Row(
                  children: [
                    const RegisterPictureLayout(),
                    ThemeHelper.horizontalSpaceLargeX,
                    Expanded(
                      child: FormInputFieldContainer(
                        focusNode: nameNode,
                        controller: nameController,
                        borderColor: const Color(0xFF1CBA62),
                        underlineBorder: false,
                        labelTextStyle: ThemeStyle.subheadingStyle
                            .copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                        onFieldSubmitted: (value) {},
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.text,
                        hintText: AppStrings.name.tr,
                      ),
                    ),
                    ThemeHelper.horizontalSpaceLargeX,
                    SizedBox(
                      width: ScreenHelpers.isMobile ? 50 : 75,
                      child: FormInputFieldContainer(
                        focusNode: ageNode,
                        controller: ageController,
                        borderColor: const Color(0xFF1CBA62),
                        underlineBorder: false,
                        labelTextStyle: ThemeStyle.subheadingStyle
                            .copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                        onFieldSubmitted: (value) {},
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.number,
                        hintText: AppStrings.age.tr,
                        padding: const EdgeInsets.all(0),
                      ),
                    ),
                  ],
                ),
              ),
              BorderedButton(
                width: ScreenHelpers.isMobile ? 30.w : 40.w,
                height: ScreenHelpers.isMobile ? 36 : 55,
                backgroundColor: ThemeColor.green00Color,
                borderWidth: 0,
                onTap: () {
                  Get.toNamed(Routes.chooseCourse);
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
