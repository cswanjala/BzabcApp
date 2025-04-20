import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/game_questions/controllers/game_questions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class StarContainer extends StatelessWidget {
  StarContainer({super.key, this.correctAns = 0, this.wrongAns = 0});
  final GamePlayController _gamePlayController = Get.put(GamePlayController());
  final int correctAns;
  final int wrongAns;

  @override
  Widget build(BuildContext context) {
    return ScreenHelpers.isMobile
        ? Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: AppColors.starContainerBg,
                borderRadius: BorderRadius.circular(10)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStars(Colors.grey, 30),
                _buildStars(AppColors.starYellow, correctAns,
                    key: _gamePlayController.yellowStarKey),
                _buildStars(AppColors.starGreen, wrongAns,
                    key: _gamePlayController.blueStarKey),
              ],
            ))
        : SizedBox(
            child: Row(
              children: [
                _buildStars(AppColors.starYellow, correctAns,
                    key: _gamePlayController.yellowStarKey),
                const SizedBox(width: 15),
                _buildStars(AppColors.starGreen, wrongAns,
                    key: _gamePlayController.blueStarKey),
                const SizedBox(width: 15),
                _buildStars(Colors.grey, 30),
              ],
            ),
          );
  }

  _buildStars(Color starColor, int value, {GlobalKey? key}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(
          Icons.star,
          key: key,
          color: starColor,
          size: 100.w * (ScreenHelpers.isMobile ? 0.05 : 0.03),
        ),
        ThemeText.body(
          '$value',
          fontSize: 100.w * (ScreenHelpers.isMobile ? 0.032 : 0.025),
          fontWeight: FontWeight.w400,
          color: Colors.white,
        ),
      ],
    );
  }
}
