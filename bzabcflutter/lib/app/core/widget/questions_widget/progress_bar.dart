import 'package:bzabcflutter/app/core/widget/questions_widget/timer_animation.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/vertical_star_container.dart';
// import 'package:bzabcflutter/app/core/widget/timer_animation.dart';
import 'package:bzabcflutter/app/modules/game_questions/controllers/game_questions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class ProgressBar extends AppWidgetState {
  ProgressBar({super.key});
  final GamePlayController _gamePlayController = Get.put(GamePlayController());

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return RotatedBox(
        quarterTurns:ScreenHelpers.isMobile ? -45 : 0,
        child: Stack(
          children: [
            Obx(
              () => Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 100.w *
                      (!isMobile
                          ? ((100.w / 1297.7) * 0.035)
                          : ((100.h / 411.5) * 0.07)),
                  width: double.infinity,
                  child: TimerAnimation(
                    timer: _gamePlayController.timer.value,
                  ),
                ),
              ),
            ),
            !isMobile
                ? Positioned(
                    right: 0,
                    child: Obx(
                      () => StarContainer(
                        correctAns: _gamePlayController.correctAnsCount.value,
                        wrongAns: _gamePlayController.wrongAnsCount.value,
                      ),
                    ),
                  )
                : const SizedBox()
          ],
        ));
  }
}
