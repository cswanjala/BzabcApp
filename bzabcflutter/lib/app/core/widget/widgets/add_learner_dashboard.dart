// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:screen_layout/screen_layout.dart';

class AddLearnerDashboard extends StatelessWidget {
  AddLearnerDashboard({
    super.key,
    required this.width,
    required this.smallPadding,
    required this.isParent,
  });

  final double width;
  final double smallPadding;
  Rx<bool> isParent;

  @override
  Widget build(BuildContext context) {
    FontSizer().init(context);
    return Column(
      children: <Widget>[
        Container(
          //    color: Colors.blue,
          //  height: width ,
          width: width,
          padding: EdgeInsets.symmetric(
            vertical: smallPadding,
            horizontal: smallPadding,
          ),
          child: AspectRatio(
            aspectRatio: 1,
            child: DottedBorder(
              color: AppColors.purplePrimary,
              strokeWidth: 1,
              dashPattern: const [6, 6],
              radius: Radius.circular(3.h),
              strokeCap: StrokeCap.square,
              borderType: BorderType.RRect,
              child: Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: AppColors.purplePrimary,
                    padding: const EdgeInsets.all(5),
                  ),
                  child: Icon(
                    Icons.add,
                    size: width / 3.4,
                    color: AppColors.pageBackgroundAlt2,
                  ),
                  onPressed: () {
                    if (isParent.value == true) {
                      Get.toNamed(Routes.addLearnerProfilePage);
                    } else {
                      Fluttertoast.showToast(
                          msg: 'Not available for teachers');
                    }
                  },
                ),
              ),
            ),
          ),
        ),
        Center(
          child: Text(
            AppStrings.addLearner.tr,
            style:
                isMobile ? FontSizer.arialNarrow16 : FontSizer.arialNarrow22,
          ),
        ),
      ],
    );
  }
}
