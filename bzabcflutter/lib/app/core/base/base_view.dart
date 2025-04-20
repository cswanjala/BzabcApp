// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_login_controller.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_widget_helper.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:bzabcflutter/app/modules/choose_zone/controllers/choose_zone_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import 'package:screen_layout/screen_layout.dart';
import '/app/core/base/base_controller.dart';
import '/app/core/model/page_state.dart';
import '/app/core/values/app_colors.dart';
import '/app/core/widget/loading.dart';
import '/flavors/build_config.dart';

abstract class BaseView<Controller extends BaseController>
    extends GetView<Controller> {
  BaseView({super.key});

  final GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();

  final bool isMobile = ScreenHelpers.isMobile;

  final Logger logger = BuildConfig.instance.config.logger;

  Widget body(BuildContext context);

  dynamic appBarText() => null;

  List<Widget>? appBarActions(BuildContext context) => [
    IconButton(
        onPressed: () => controller.logout(context),
        icon: const Icon(Icons.logout))
  ];

  double appBarHeight() => isMobile ? 55.1.hMob : 95.hTab;

  List<Widget>? appBarActionsAll(BuildContext context) => [
<<<<<<< HEAD
        Obx(() => controller.zoneState == 2 || controller.zoneState == 1
            // ignore: unrelated_type_equality_checks
            ? controller.showBaseWidgets == true
                ? Padding(
                    padding: EdgeInsets.only(
                        right: ScreenHelpers.isMobile
                            ? 60.wTab * 926 / 1024
                            : 64.wTab),
                    child: ThemeWidgetHelper.greenButton(
                      textStyle: ScreenHelpers.isMobile
                          ? FontSizer.arialBold16White
                          : FontSizer.arialBold20White,
                      fontSize: ScreenHelpers.isMobile
                          ? FontSizer.arialBold16White?.fontSize
                          : FontSizer.arialBold20White?.fontSize,
                      // height:ScreenHelpers.isMobile ? 40 : 55,
                      text: controller.zoneState == 2
                          ? AppStrings.learnerZone.tr
                          : AppStrings.adultZone.tr,
                      onTap: () => changeZone(
                          context, controller.zoneState == 2 ? false : true),
                      //  width:ScreenHelpers.isMobile ? 25.w : 22.w,
                    ),
                  )
                : Container()
            : Container()), ...appBarActions(context)!
      ];

  PreferredSizeWidget? appBar(BuildContext context) {
    FontSizer().init(context);
    FontSizer().init(context);
=======
    Obx(() => controller.zoneState == 2 || controller.zoneState == 1
        ? controller.showBaseWidgets == true
        ? baseWidgets(context)
        : Container()
        : Container()), ...?appBarActions(context)
  ];

  Padding baseWidgets(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: ScreenHelpers.isMobile ? 60.wTab * 926 / 1024 : 64.wTab,
      ),
      child: ThemeWidgetHelper.greenButton(
        textStyle: ScreenHelpers.isMobile
            ? fontSizer.arialBold16White
            : fontSizer.arialBold20White,
        fontSize: ScreenHelpers.isMobile
            ? fontSizer.arialBold16White?.fontSize
            : fontSizer.arialBold20White?.fontSize,
        text: controller.zoneState == 2
            ? AppStrings.learnerZone.tr
            : AppStrings.adultZone.tr,
        onTap: () =>
            changeZone(context, controller.zoneState == 2 ? false : true),
      ),
    );
  }

  PreferredSizeWidget? appBar(BuildContext context) {
    fontSizer().init(context);
>>>>>>> review
    return appBarText() != null
        ? PreferredSize(
      preferredSize:
      Size.fromHeight(appBarHeight()), // here the desired height
      child: AppBar(
        elevation: controller.isProfileEditable.value ? 0 : 1,
        backgroundColor: AppColors.appBarColor,
        titleSpacing: 0.0,
        title: SizedBox(
          height: appBarHeight(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Obx(() {
                if (controller.userResponse.isNotEmpty) {
                  UserResponse user =
                  (controller.childResponse.isNotEmpty
                      ? controller.childResponse[0]
                      : controller.userResponse[0]) as UserResponse;

<<<<<<< HEAD
                        // ignore: unrelated_type_equality_checks
                        return controller.showBaseWidgets == true
                            ? Container(
                                padding: EdgeInsets.only(
                                  left: ScreenHelpers.isTablet
                                      ? 2.h
                                      : Platform.isIOS
                                          ? controller.isProfileEditable.value
                                              ? 0.h
                                              : 2.h
                                          : controller.isProfileEditable.value
                                              ? 0.h
                                              : 4.55.h,
                                ),
                                height: appBarHeight() - 2.h,
                                child: Row(children: <Widget>[
                                  controller.isProfileEditable.value
                                      ? Container(
                                          margin: EdgeInsets.symmetric(
                                            horizontal: 3.5.h,
                                          ),
                                          width: 10.h,
                                          height: 10.h,
                                          child: controller.questionRiveIcon(),
                                        )
                                      : Container(),
                                  GestureDetector(
                                    onTap: () {
                                      if (controller.userResponse.isNotEmpty &&
                                          controller.isProfileEditable.value) {
                                        Get.toNamed(
                                            Routes.editParentProfilePage,
                                            arguments:
                                                controller.userResponse[0]);
                                      }
                                    },
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(1.3.w),
                                      child: CachedNetworkImage(
                                        cacheManager: cacheConfig(
                                            'userAvatarSmall${user.id}', 30),
                                        imageUrl: user.avatarSmall,
                                        placeholder: (context, url) =>
                                            const ShimmerAnimationWidget(
                                          color: AppColors.greenDark,
=======
                  return controller.showBaseWidgets == true
                      ? Container(
                    padding: EdgeInsets.only(
                      left: ScreenHelpers.isTablet ? 2.h : Platform.isIOS
                          ? controller.isProfileEditable.value ? 0.h : 2.h
                          : controller.isProfileEditable.value ? 0.h : 4.55.h,
                    ),
                    height: appBarHeight() - 2.h,
                    child: Row(children: <Widget>[
                      controller.isProfileEditable.value
                          ? Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 3.5.h,
                        ),
                        width: 10.h,
                        height: 10.h,
                        child: controller.questionRiveIcon(),
                      )
                          : Container(),
                      GestureDetector(
                        onTap: () {
                          if (controller.userResponse.isNotEmpty &&
                              controller.isProfileEditable.value) {
                            Get.toNamed(
                                Routes.EditParentProfilePage,
                                arguments:
                                controller.userResponse[0]);
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1.3.w),
                          child: CachedNetworkImage(
                            cacheManager: CacheConfig(
                                'userAvatarSmall${user.id}', 30),
                            imageUrl: user.avatarSmall,
                            placeholder: (context, url) =>
                            const ShimmerAnimationWidget(
                              color: AppColors.greenDark,
                            ),
                            errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                          ),
                        ),
                      ),
                      SizedBox(width: 1.w),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              '${user.firstName} ${user.lastName}',
                              style: isMobile
                                  ? fontSizer.arialBold15White
                                  : fontSizer.arialBold20White,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              user.roles.first.name == 'Parents'
                                  ? 'Parent'
                                  : 'Teacher',
                              style: isMobile
                                  ? fontSizer.arialNarrow12White
                                  : fontSizer.arialNarrow16White,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          controller.isProfileEditable.value
                              ? Expanded(
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.start,
                              children: [
                                Text(
                                  '${user.active.toString()}h  .  ',
                                  style: isMobile
                                      ? fontSizer.arialNarrow12White
                                      : fontSizer.arialNarrow16White,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    if (controller.userResponse
                                        .isNotEmpty) {
                                      Future.delayed(
                                        const Duration(seconds: 1),
                                            () => Get.toNamed(
                                          Routes.EditParentProfilePage,
                                          arguments:
                                          controller.userResponse[0],
>>>>>>> review
                                        ),
                                      );
                                    }
                                  },
                                  child: SizedBox(
                                    height: appBarHeight() / 5,
                                    width: appBarHeight() / 5,
                                    child: controller.editUserRiveIcon(),
                                  ),
<<<<<<< HEAD
                                  SizedBox(width: 1.w),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Expanded(
                                        child: Text(
                                          '${user.firstName} ${user.lastName}',
                                          style: isMobile ? FontSizer.arialBold15White : FontSizer.arialBold20White,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          user.roles.first.name == 'Parents' ? 'Parent' : 'Teacher',
                                          style: isMobile ? FontSizer.arialNarrow12White : FontSizer.arialNarrow16White,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      controller.isProfileEditable.value
                                          ? Expanded(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${user.active.toString()}h  .  ',
                                              style: isMobile ? FontSizer.arialNarrow12White : FontSizer.arialNarrow16White,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                if (controller.userResponse.isNotEmpty) {
                                                  Future.delayed(const Duration(seconds: 1)).then(
                                                        (value) => Get.toNamed(
                                                      Routes.editParentProfilePage,
                                                      arguments: controller.userResponse[0],
                                                    ),
                                                  );
                                                }
                                              },
                                              child: SizedBox(
                                                child: controller.editUserRiveIcon(),
                                                height: appBarHeight() / 5,
                                                width: appBarHeight() / 5,
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                          : Container(),
                                    ],
                                  )
                                ]),
                              )
                            : Container();
                      } else {
                        return Container();
                      }
                    }),
                    appBarText() is String
                        ? Text('${appBarText()}',
                            style: isMobile
                                ? FontSizer.arialBold18White
                                : FontSizer.arialBold26White)
                        : appBarText(),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: appBarActionsAll(context)!,
                    )
                  ],
                ),
              ),
=======
                                )
                              ],
                            ),
                          )
                              : Container(),
                        ],
                      )
                    ]),
                  )
                      : Container();
                } else {
                  return Container();
                }
              }),
              appBarText() is String
                  ? Text('${appBarText()}',
                  style: isMobile
                      ? fontSizer.arialBold18White
                      : fontSizer.arialBold26White)
                  : appBarText(),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: appBarActionsAll(context)!,
              )
            ],
          ),
        ),
>>>>>>> review

        toolbarHeight: appBarHeight(),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
    )
        : null;
  }

  @override
  Widget build(BuildContext context) {
    FontSizer().init(context);
    return Stack(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            image: backgroundImage() != null
                ? DecorationImage(
              image: AssetImage(backgroundImage()!),
              fit: BoxFit.fill,
            )
                : null,
          ),
        ),
        annotatedRegion(context),
<<<<<<< HEAD
        Obx(() => controller.pageState == PageState.loading
            ? _showLoading()
            : Container()),
=======
        Obx(() =>
        controller.pageState == PageState.LOADING ? _showLoading() : Container()),
>>>>>>> review
      ],
    );
  }

  Widget annotatedRegion(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        //Status bar color for android
        statusBarColor: Colors.transparent,
      ),
      child: Material(
        color: Colors.transparent,
        child: pageScaffold(context),
      ),
    );
  }

  Widget pageScaffold(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
      child: WillPopScope(
        onWillPop: () => onWillPop(),
        child: Scaffold(
          //sets ios status bar color
          resizeToAvoidBottomInset: resizeToAvoidBottomInset(),
          backgroundColor: pageBackgroundColor(),
          key: globalKey,
          appBar: appBar(context),
          floatingActionButton: floatingActionButton(),
          body: pageContent(context),
          bottomNavigationBar: bottomNavigationBar(context),
          drawer: drawer(),
        ),
      ),
    );
  }

  Widget pageContent(BuildContext context) {
    return safeArea()
        ? Container(
      width: double.maxFinite,
      color: AppColors.pageBackground,
      child: SafeArea(
        left: true,
        right: false,
        bottom: false,
        child: body(context),
      ),
    )
        : body(context);
  }

  String? backgroundImage() => null;

  Color pageBackgroundColor() =>
      backgroundImage() == null ? AppColors.pageBackground : Colors.transparent;

  Color statusBarColor() => AppColors.pageBackground;

  Widget? floatingActionButton() => null;

  dynamic bottomNavigationBar(BuildContext context) => null;

  Widget? drawer() => null;

  bool resizeToAvoidBottomInset() => true;

  Future<bool> onWillPop() async {
    return true;
  }

  Widget _showLoading() => const Loading();

  bool safeArea() => true;

  changeZone(BuildContext context, bool goToAdult) {
    if (goToAdult) {
      Future.delayed(
        const Duration(milliseconds: 300),
            () {
          showDialog<void>(
            context: context,
            barrierDismissible:
            controller.userResponse[0].active == 1, // user must tap button!
            builder: (BuildContext context) {
              return controller.userResponse[0].active == 1
                  ? AlertDialog(
                actionsPadding: const EdgeInsets.all(0.0),
                contentPadding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width < 600 ? 5.0 : 15.0,
                  right: 15,
                  top: 10.0,
                ),
                backgroundColor: AppColors.white,
                buttonPadding: const EdgeInsets.all(0.0),
                title: Text('Enter password to go to adult zone.',
                    style: ThemeStyle.heading3Style),
                content: SingleChildScrollView(
                  child: ListBody(
                    children: <Widget>[
                      TextField(
                        onChanged: (value) {
                          controller.passwordValue.value = value;
                        },
                        obscureText: true,
                        decoration: const InputDecoration(
                          hintText: "Please Enter password",
                        ),
                      ),
                    ],
                  ),
                ),
                actions: <Widget>[
                  TextButton(
                    child: const Text('Cancel'),
                    onPressed: () {
                      Get.back();
                    },
                  ),
                  GetBuilder<BaseLoginController>(
                      builder: (BaseLoginController loginController) {
                        return TextButton(
                          child: const Text('Submit'),
                          onPressed: () {
                            if (controller.passwordValue.value == "") {
                              controller.showErrorMessage(
                                  "password should have at least 6 characters");
                            } else {
                              if (controller.userResponse.isNotEmpty) {
                                loginController.login(
                                    email: (controller.userResponse[0]).email!,
                                    password: controller.passwordValue.value,
                                    onError: (e) {
                                      controller.showErrorMessage(
                                          "user Credentials doesn't match");
                                    });
                              } else {
                                controller.deleteTokenAndLogout();
                              }
                            }
                            controller.zoneState = 2;
                          },
                        );
                      }),
                ],
              )
                  : SimpleDialog(
                contentPadding: const EdgeInsets.only(
                  left: 15.0,
                  right: 15,
                  top: 20.0,
                  bottom: 20.0,
                ),
                title: Text(
                    'To access the adult zone for managing your account, please confirm your email address. \nYou will now be taken to the learning navigation page.',
                    style: ThemeStyle.heading3Style),
                titlePadding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 24.0),
              );
            },
          );
          if (controller.userResponse[0].active == 0) {
            // When parent email is not activated send to Kids Dashboard after 5 seconds
            Future.delayed(
              const Duration(seconds: 5),
                  () {
                Navigator.pop(context);
                Get.put(ChooseZoneController()).studentLogin(
                    username: Get.put(ChooseZoneController()).allStudents[0].username);
                // Get.put(ParentDashboardController())
                // Get.offAllNamed(Routes.ChooseZone);
              },
            );
          }
        },
      );
    } else {
      controller.zoneState = 1;
      Get.offAllNamed(Routes.chooseZone);
    }
  }
}
