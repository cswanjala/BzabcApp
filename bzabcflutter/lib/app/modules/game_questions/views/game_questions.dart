import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/image_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/info_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/keypad_layout.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/progress_bar.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/side_menu.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/solve_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/star_animation_new.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/vertical_star_container.dart';
import 'package:bzabcflutter/app/modules/game_questions/controllers/game_questions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';import 'package:screen_layout/screen_layout.dart';

class GameQuestions extends BaseView<GamePlayController> {
  GameQuestions({super.key});

  @override
  Widget body(BuildContext context) {
    return Stack(
      children: [
        // Game Screen
        Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    Images.bg,
                  ),
                  fit: BoxFit.fill)),
          child:ScreenHelpers.isMobile ? _phoneView(context) : _tabletView(context),
        ),

        //Star Animation
        Obx(() => StarAnimationNew(
              key: controller.starKey,
              isCorrectAns: controller.isTrueAns.value,
            )),
      ],
    );
  }

  Widget _buildMainPlayArea(BuildContext context) {
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Column(
        children: [
          Expanded(
            child: Container(
              // color: AppColors.upperBg,
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: const Row(
                children: [
                  Expanded(flex: 3, child: ImageContainer()),
                  SizedBox(width: 20),
                  Expanded(
                    flex: 2,
                    child: InfoContainer(
                        title: 'Adding With 1',
                        description:
                            'Select the correct Answer. Hit enter or wait for the timer to finish.'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              //  color: AppColors.lowerBg,
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Obx(
                            () => SolveContainer(
                              title: 'Solve',
                              firstValue: controller.firstValue.value,
                              secondValue: controller.secondValue.value,
                              operator: controller.operator.value,
                              fontSize: (isMobile ? 0.06 : 0.08),
                              isTrueAns: controller.isTrueAns.value,
                              actualAns: controller.actualAns.value,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(child: KeypadLayout()),
                      ],
                      //     ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabletView(BuildContext context) => Row(
        children: [
          const SideMenu(),
          Expanded(
            child: Column(
              children: [
                ProgressBar(),
                Expanded(child: _buildMainPlayArea(context)),
              ],
            ),
          ),
        ],
      );

  Widget _phoneView(BuildContext context) => Row(
        children: [
          const SideMenu(),
          Expanded(flex: 5, child: _buildMainPlayArea(context)),
          Expanded(
            child: Column(
              children: [
                Expanded(
                    flex: 1,
                    child: Container(
                        padding: const EdgeInsets.only(
                            top: 10, bottom: 10, right: 10),
                        // color: AppColors.upperBg,
                        child: Obx(() => StarContainer(
                              correctAns: controller.correctAnsCount.value,
                              wrongAns: controller.wrongAnsCount.value,
                            )))),
                Expanded(
                  child: Container(),
                )
              ],
            ),
          ),
          ProgressBar(),
        ],
      );

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
