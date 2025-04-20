
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/core/circular_gradient_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:rive/rive.dart' as rive;
import 'package:screen_layout/screen_layout.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

void showToast(String toast) {
  Fluttertoast.showToast(msg: toast);
}

class TeacherChildImageNameContainer extends StatelessWidget {
  final int? studentId;
  final String? studentImage;
  final String? firstName;
  final String? lastName;
  final Function? onTapReport;
  final Function? onTapTreasure;
  final Function? onTapEdit;
  final String? studentSchoolName;
  final double? width;
  final double? fullHeight;
  final double? smallPadding;
  final List<rive.RiveAnimationController>? riveControllers;

  TeacherChildImageNameContainer(
      {super.key,
      this.studentId,
      this.studentImage,
      this.firstName,
      required this.lastName,
      this.onTapReport,
      this.onTapTreasure,
      this.onTapEdit,
      this.studentSchoolName,
      this.width,
      this.fullHeight,
      this.riveControllers,
      this.smallPadding});

  final bool _isMobile = ScreenHelpers.isMobile;
  @override
  Widget build(BuildContext context) {
    final BorderRadius radiuss =
        BorderRadius.all(Radius.circular(_isMobile ? 15 : 20));
<<<<<<< HEAD
    FontSizer().init(context);
=======
    fontSizer().init(context);
>>>>>>> review
    return SizedBox(
      // color: Colors.red,
      width: width!,
      height: fullHeight,
      child: Column(
        children: <Widget>[
          SizedBox(
            width: width!,
            height: width,
            child: Stack(
              // fit: StackFit.loose,
              // alignment: Alignment.bottomLeft,
              children: <Widget>[
                Container(
                    // color: Colors.lightGreen,
                    width: width!,
                    height: fullHeight!,
                    padding: EdgeInsets.symmetric(
                      vertical: smallPadding!,
                      horizontal: smallPadding!,
                    ),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: radiuss,
                          border: Border.all(
                            color: AppColors.imageBorderColorPurple,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.imageBoxshadowColor,
                              blurRadius: 22.0,
                              spreadRadius: 22.0,
                            ),
                          ],
                        ),
                        child: studentImage == null
                            ? Shimmer(
                                duration: const Duration(seconds: 3), //Default value
                                interval: const Duration(
                                    seconds:
                                        0), //Default value: Duration(seconds: 0)
                                color: Colors.white, //Default value
                                colorOpacity: 0, //Default value
                                enabled: true, //Default value
                                direction:
                                    const ShimmerDirection.fromLTRB(), //Default Value
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: radiuss,
                                    border: Border.all(
                                      color: AppColors.imageBorderColorPurple,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: AppColors.imageBoxshadowColor,
                                        blurRadius: 22.0,
                                        spreadRadius: 22.0,
                                      ),
                                    ],
                                    color: Colors.deepPurple,
                                  ),
                                ),
                              )
                            : ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(_isMobile ? 15 : 20),
                                child: CachedNetworkImage(
                                  imageUrl: studentImage!,
                                  placeholder: (context, url) => Shimmer(
                                    duration:
                                        const Duration(seconds: 3), //Default value
                                    interval: const Duration(
                                        seconds:
                                            0), //Default value: Duration(seconds: 0)
                                    color: Colors.white, //Default value
                                    colorOpacity: 0, //Default value
                                    enabled: true, //Default value
                                    direction: const ShimmerDirection
                                        .fromLTRB(), //Default Value
                                    child: Container(
                                      color: Colors.deepPurple,
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.error),
                                ),
                              ),
                        //     child: Image.network(studentImage),
                      ),
                    )),
                Positioned(
                  top: 0,
                  right: 0,
                  child: CircularGradientButton(
                    dimension: _isMobile ? 22.26.hMob : 32.hTab,
                    //  dimension: 25.h,
                    backgroundColor: Colors.transparent,
                    onPressed: onTapEdit ?? () {},
                    icon: rive.RiveAnimation.asset(
                      'assets/rive/icons/edit-user-round.riv',
                      fit: BoxFit.contain,
                      controllers: [
                        // edituserLoadController,
                        riveControllers![0]
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // isMobile
          //     ? ThemeHelper.verticalSpaceSmall
          //     : ThemeHelper.verticalSpaceRegular,
          Center(
            child: Text(
              '${firstName ?? ""} ${lastName ?? ""}',
              style:
                  _isMobile ? FontSizer.arialNarrow16 : FontSizer.arialNarrow22,
            ),
          ),

          // ThemeHelper.verticalSpaceSmall,
          Center(
            child: Text(
              studentSchoolName ?? "",
              style:
                  _isMobile ? FontSizer.arialNarrow11 : FontSizer.arialNarrow16,
              textAlign: TextAlign.center,
              maxLines: 1,
            ),
          ),
          SizedBox(height: _isMobile ? 8.hMob : 12.hTab),
          stackedBorderedButton(
            onTap: onTapReport,
            title: AppStrings.reports.tr,
            icon: rive.RiveAnimation.asset(
              'assets/rive/icons/reports.riv',
              controllers: riveControllers!.sublist(1, 3),
              fit: BoxFit.contain,
            ),
            backgroundColor: AppColors.greenPrimary,
          ),
          SizedBox(height: _isMobile ? 6.hMob : 8.hTab),
          stackedBorderedButton(
            onTap: onTapTreasure,
            title: AppStrings.treasure.tr,
            icon: rive.RiveAnimation.asset(
              'assets/rive/icons/treasure.riv',
              fit: BoxFit.contain,
              controllers: riveControllers!.sublist(3),
            ),
            backgroundColor: AppColors.bluePrimary,
          ),
        ],
      ),
    );
  }

  Widget stackedBorderedButton({
    Widget? icon,
    String? title,
    Function? onTap,
    Color? backgroundColor,
  }) {
    return SizedBox(
      // color: Colors.red,
      width: width!,
      height: _isMobile ? 37.29.hMob : 48.hTab,
      child: Stack(
        alignment: AlignmentDirectional.centerStart,
        children: <Widget>[
          Positioned(
            right: 0,
            left: _isMobile ? 5.h : 6.h,
            child: BorderedButton(
              height: _isMobile ? 26.26.hMob : 36.hTab,
              backgroundColor: backgroundColor!,
              borderWidth: 0,
              onTap: onTap!,
              child: Text(
                title!,
                style: _isMobile
                    ? FontSizer.luckiestGuy14
                    : FontSizer.luckiestGuy20,
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: SizedBox(
              height: 8.h,
              width: 8.h,
              child: icon!,
            ),
          ),
        ],
      ),
    );
  }
}
