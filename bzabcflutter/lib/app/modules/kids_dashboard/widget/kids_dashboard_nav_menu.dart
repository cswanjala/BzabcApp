import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/widgets/dashboard_list_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class KidzDashboardNavMenu extends StatefulWidget {
  const KidzDashboardNavMenu({super.key});

  @override
  State<KidzDashboardNavMenu> createState() => _KidzDashboardNavMenuState();
}

class _KidzDashboardNavMenuState extends AppScreenState<KidzDashboardNavMenu> {
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      // color: AppColors.pageBackground,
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
                  ScreenHelpers.isMobile ? (3.5 / 3.0) : (3.5 / 3.0),
              scrollDirection: Axis.vertical,
              mainAxisSpacing: ScreenHelpers.isMobile ? 0 : 22,
              crossAxisSpacing: ScreenHelpers.isMobile ? 23 : 44,
              crossAxisCount: 3,
              children: <Widget>[
                DashboardListWidget(
                  title: AppStrings.statusCourses.tr,
                  leadingIcon: Icons.auto_graph_sharp,
                  backColor: AppColors.colorPrimaryGreen,
                  onTap: () {
                    // Get.toNamed(Routes.AdultLoginAccountNav);
                  },
                  // text: 'Lorem ipsum is a dummy text',
                ),
                DashboardListWidget(
                  title: AppStrings.myTreasures.tr,
                  leadingIcon: Icons.remember_me,
                  backColor: AppColors.colorLightBlue,
                  // text: 'Lorem ipsum is a dummy text',
                ),
                DashboardListWidget(
                  title: AppStrings.coinsDiamonds.tr,
                  leadingIcon: Icons.settings,
                  backColor: AppColors.colorLightBlue,
                  // text: 'Lorem ipsum is a dummy text',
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
