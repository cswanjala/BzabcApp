import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/modules/login_adult_account/controllers/login_adult_account_controller.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class LoginAdultAccountPage extends BaseView<LoginAdultAccountController> {
  final parentSignedBgColor = AppColors.blueBg;
  final borderColor = AppColors.purpleBorder;

  LoginAdultAccountPage({super.key}); //todo: set color
  @override
  Widget body(BuildContext context) {
    return Obx(
      () => Container(
        color: controller.signUpIsDone.value
            ? parentSignedBgColor
            : AppColors.pageBackground,
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: ScreenHelpers.isMobile ? 10 : 20,
              ),
              _topRow(),
              controller.signUpIsDone.value
                  ? _messageView()
                  : _middleAndBottomViews(),
              SizedBox(
                height: ScreenHelpers.isMobile ? 20 : 40,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topRow() {
    final viewHeight = ScreenHelpers.isMobile ? 30.h : 30.h;
    final double hSpaserWidth = ScreenHelpers.isMobile ? 15.w : 0;
    return SizedBox(
      height: viewHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _topRowChildView(viewHeight),
          SizedBox(width: hSpaserWidth),
          _topRowLinkView(viewHeight),
          SizedBox(width: hSpaserWidth),
          _topRowParentView(viewHeight),
        ],
      ),
    );
  }

  UserResponse? _getChild() {
    UserResponse? user;
    if (controller.userResponse.isNotEmpty) {
      user = controller.userResponse.first;
    }
    return user;
  }

  Widget _topRowChildView(double width) {
    return SizedBox(
      width: width,
      child: Obx(
        () {
          final user = _getChild();
          return Column(
            children: [
              SizedBox(
                width: width * 0.55,
                height: width * 0.55,
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: borderColor,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(20),
                      ),
                    ),
                    child: user != null
                        ? CachedNetworkImage(
                            cacheManager:
                                cacheConfig('userAvatar${user.id}', 30),
                            imageUrl: user.avatarSmall,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Shimmer(
                              duration: const Duration(seconds: 1), //Default value
                              interval: const Duration(
                                  seconds:
                                      1), //Default value: Duration(seconds: 0)
                              color: Colors.white, //Default value
                              colorOpacity: 0, //Default value
                              enabled: true, //Default value
                              direction:
                                  const ShimmerDirection.fromLTRB(), //Default Value
                              child: Container(
                                color: Colors.grey[400]!,
                              ),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          )
                        //  Image.network(user.avatarSmall, fit: BoxFit.cover)
                        : Container(),
                  ),
                ),
              ),
              user != null
                  ? _profileInfo(user.username ?? '', user.schoolName ?? '')
                  : Container(),
            ],
          );
        },
      ),
    );
  }

  Widget _topRowLinkView(double width) {
    return SizedBox(
      width: width,
      child: Column(
        children: [
          SizedBox(
            width: width * 0.55,
            child: Image.asset(
              Images.link,
            ),
          ),
          SizedBox(
            height: width * 0.1,
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              AppStrings.schoolLink.tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: ScreenHelpers.isMobile ? 24 : 32,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topRowParentView(double width) {
    return SizedBox(
      width: width,
      child: Column(
        children: [
          SizedBox(
            height: width * 0.55,
            width: width * 0.55,
            child: const CircleAvatar(
              radius: 15,
              backgroundImage: AssetImage('assets/images/default_user.png'),
            ),
          ),
          controller.signUpIsDone.value
              ? _profileInfo(controller.email, AppStrings.parent.tr)
              : _profileInfo(AppStrings.your.tr, AppStrings.parent.tr),
        ],
      ),
    );
  }

  Widget _middleAndBottomViews() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: ScreenHelpers.isMobile ? 20 : 4.h,
        ),
        ThemeText.headingThree(
          AppStrings.wouldYouLikeToLinkToParentsAccount.tr,
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: ScreenHelpers.isMobile ? 20 : null,
        ),
        ThemeHelper.verticalSpaceSmallest,
        ThemeText.headingThree(
          AppStrings.aConfirmationLinkWillBeSentToYourEmail.tr,
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: ScreenHelpers.isMobile ? 12 : 16,
        ),
        isMobile
            ? ThemeHelper.verticalSpaceRegular
            : ThemeHelper.verticalSpaceLarge,
        SizedBox(
          width: 45.w,
          height: ScreenHelpers.isMobile ? 42 : 75,
          child: FormInputFieldContainer(
            backgroundColor: AppColors.appBarColor,
            focusNode: controller.emailFocusNode,
            controller: controller.emailController,
            borderColor: const Color(0x33ffffff),
            borderWidth: 1,
            borderRadius: 17,
            underlineBorder: false,
            labelTextStyle: ThemeStyle.subheadingStyle
                .copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
            onFieldSubmitted: (value) {},
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.emailAddress,
            hintText: AppStrings.adultEmail.tr.toUpperCase(),
            padding: EdgeInsets.symmetric(
                horizontal: ScreenHelpers.isMobile ? 12.5.w : 15.w),
          ),
        ),
        isMobile
            ? ThemeHelper.verticalSpaceMedium
            : ThemeHelper.verticalSpaceLarge,
        BorderedButton(
          width: 45.w,
          height: ScreenHelpers.isMobile ? 42 : 70,
          backgroundColor: ThemeColor.green00Color,
          borderWidth: 0,
          onTap: () {
            controller.signUpCheckDetails();
          },
          child: ThemeText.subheading(
            AppStrings.signUp.tr,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        isMobile
            ? ThemeHelper.verticalSpaceMedium
            : ThemeHelper.verticalSpaceLargeX,
        InkWell(
          onTap: () {
            Get.toNamed(Routes.kidsDashboard);
          },
          child: ThemeText.subheading(
            AppStrings.noThanks.tr,
            color: const Color(0xFFFDA52A),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _profileInfo(String title, String subtitle) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w400,
                fontSize: ScreenHelpers.isMobile ? 20 : 32,
              ),
              //overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              subtitle,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w400,
                fontSize: ScreenHelpers.isMobile ? 12 : 16,
              ),
              //overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageView() {
    return Container(
      width: ScreenHelpers.isMobile ? 450 : 650,
      margin: EdgeInsets.only(top: 5.h),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: borderColor,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(20))),
      child: Column(
        children: [
          SizedBox(
            height: ScreenHelpers.isMobile ? 20 : 10.h,
          ),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: ScreenHelpers.isMobile ? 30 : 80),
            child: ThemeText.subheading(
              AppStrings.aConfirmationLinkHasBeenSentToYourEmail.tr,
              color: borderColor,
              fontWeight: FontWeight.w600,
              fontSize: ScreenHelpers.isMobile ? 18 : 28,
            ),
          ),
          SizedBox(
            height: ScreenHelpers.isMobile ? 15 : 28,
          ),
          BorderedButton(
            width: ScreenHelpers.isMobile ? 80 : 140,
            height: ScreenHelpers.isMobile ? 44 : 60,
            backgroundColor: ThemeColor.green00Color,
            borderWidth: 0,
            onTap: () {
              Get.offAllNamed(Routes.KidsDashboard);
            },
            child: ThemeText.subheading(
              AppStrings.ok.tr,
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: ScreenHelpers.isMobile ? 26 : 36,
            ),
<<<<<<< HEAD
            backgroundColor: ThemeColor.green00Color,
            borderWidth: 0,
            onTap: () {
              Get.offAllNamed(Routes.kidsDashboard);
            },
=======
>>>>>>> review
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  @override
  PreferredSizeWidget? appBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(isMobile ? 54.0 : 80),
      child: Obx(
        () => AppBar(
          backgroundColor: controller.signUpIsDone.value
              ? parentSignedBgColor
              : AppColors.appBarColor,
          elevation: 10,
          shadowColor: controller.signUpIsDone.value
              ? Colors.transparent
              : AppColors.appBarColor,
          titleSpacing: 0.0,
          title: ThemeText.headingThree(
            controller.signUpIsDone.value ? '' : AppStrings.schoolLink.tr,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
          ),
          toolbarHeight: ScreenHelpers.isMobile ? 54.0 : 80,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
    );
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
