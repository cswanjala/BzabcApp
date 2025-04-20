import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/widget/widgets/dashboard_list_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import '../../subscriptions/widget/check_user_sub.dart';

class DashboardNavMenu extends StatefulWidget {
  const DashboardNavMenu({super.key});

  @override
  State<DashboardNavMenu> createState() => _DashboardNavMenuState();
}

class _DashboardNavMenuState extends AppScreenState<DashboardNavMenu> {
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      color: AppColors.pageBackground,
      height: double.infinity,
      width: double.infinity,
      padding:
          EdgeInsets.symmetric(horizontal: ScreenHelpers.isMobile ? 50 : 40),
      child: Column(
        children: [
          Expanded(
            child: GridView.count(
              shrinkWrap: true,
              childAspectRatio:
                  ScreenHelpers.isMobile ? (3.5 / 2.8) : (3.5 / 3.0),
              scrollDirection: Axis.vertical,
              mainAxisSpacing: ScreenHelpers.isMobile ? 18 : 22,
              crossAxisSpacing: ScreenHelpers.isMobile ? 50 : 44,
              crossAxisCount: 3,
              children: <Widget>[
                DashboardListWidget(
                  title: AppStrings.myLearner.tr,
                  leadingIcon: Icons.people,
                  backColor: AppColors.colorPrimaryGreen,
                  text: 'Lorem ipsum is a dummy text',
                  onTap: () {
                    Get.toNamed(Routes.learnersNav);
                  },
                ),
                DashboardListWidget(
                  title: AppStrings.enrollments.tr,
                  leadingIcon: Icons.calendar_today,
                  backColor: AppColors.colorLightBlue,
                  text: 'Lorem ipsum is a dummy text',
                  onTap: () {
                    Get.toNamed(Routes.chooseCourse);
                  },
                ),
                DashboardListWidget(
                  title: AppStrings.buySubscription.tr,
                  leadingIcon: Icons.shopping_cart_rounded,
                  backColor: AppColors.colorLightBlue,
                  text: 'Lorem ipsum is a dummy text',
                  onTap: () async {
                    final subHelp = SubscriptionHelper();
                    await subHelp.initialize();
                    subHelp.sendToSub();
                  },
                ),
                DashboardListWidget(
                  title: AppStrings.messages.tr,
                  leadingIcon: Icons.message,
                  backColor: AppColors.colorLightBlue,
                  text: 'Lorem ipsum is a dummy text',
                ),
                DashboardListWidget(
                  title: AppStrings.transactions.tr,
                  leadingIcon: Icons.attach_money_rounded,
                  backColor: AppColors.colorLightBlue,
                  text: 'Lorem ipsum is a dummy text',
                ),
                DashboardListWidget(
                  title: AppStrings.quickLinks.tr,
                  leadingIcon: Icons.link,
                  backColor: AppColors.colorLightBlue,
                  text: 'Lorem ipsum is a dummy text',
                  onTap: () {
                    Get.toNamed(Routes.editProfilePage);
                    //EditProfilePage
                  },
                ),
              ],
            ),
          ),
          SizedBox(
            height: ScreenHelpers.isMobile ? 0 : 40,
          ),
        ],
      ),
    );
  }
}
