/// quizscreen.dart
///
/// Question screen
///
/// This contains generic functions of a question screen, and
/// embeds a widget from questiontypes as appropriate to the question
///
// ignore_for_file: use_super_parameters

library;

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/core/pause_button.dart';
import 'package:bzabcflutter/app/core/widget/core/status_stars.dart';
import 'package:bzabcflutter/app/core/widget/lesson_loading_animation.dart';
import 'package:bzabcflutter/app/data/model/questiontype/quiz_body_51.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question12_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question30_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question40_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question50_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/calculator_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_11.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_12.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_13.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_20.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_21.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_22.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_30.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_40.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_50.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_60.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_70.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_math.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:bzabcflutter/app/modules/quiz/model/enums.dart';
import 'package:bzabcflutter/app/core/widget/star_animation.dart';
import 'package:bzabcflutter/app/core/widget/timer_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/countdown.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

import '../../question_types/views/question_100.dart';

class QuizScreen extends BaseView<QuizController> {
  QuizScreen({Key? key}) : super(key: key);

  @override
  bool safeArea() {
    return false;
  }

  @override
  Widget body(BuildContext context) {
    return Stack(
      children: [
        GetBuilder<QuizController>(
          builder: (controller) => controller.pagingController.isLoadingPage
              ? _loadingAnimationView()
              : isMobile
                  ? _phoneBody(context)
                  : _padBody(),
        ),
        Obx(
          () => StarAnimation(
            isCorrectAns: controller.isTrueAns.value,
            index: controller.questionCount.value,
          ),
        ),
      ],
    );
  }

  Widget _loadingAnimationView() {
    return LessonLoadingAnimation(
      lesson: controller.lesson,
      unitLessonInfo: controller.unitLessonInfo,
      isComplete: controller.setCompletedLoadingAnimation.value,
    );
  }

  Widget _padBody() {
    return Row(
      children: [
        Expanded(
          child: _buildLeftPanel(),
        ),
        AspectRatio(
          aspectRatio: ScreenHelpers.isMobile ? 1.3 : 1.2,
          child: Column(
            children: [
              _buildPadTopPanel(),
              Expanded(
                child: _questionPanel(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Question Panel
  ///
  Widget _questionPanel() {
    //
    Get.lazyPut<QuestionController>(() => QuestionController(
          template: controller.classroom.getCourseTemplate(),
        ));
    Get.lazyPut<MathQuestionController>(() => MathQuestionController());

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      transitionBuilder: (Widget child, Animation<double> animation) =>
          SlideTransition(
        position: Tween(
          begin: const Offset(0.0, -0.8),
          end: const Offset(0.0, 0.0),
        ).animate(animation),
        child: child,
      ),
      switchInCurve: Curves.bounceOut,
      switchOutCurve: Curves.fastLinearToSlowEaseIn,
      child: controller.currentInstance != null &&
              controller.pagingController.isLoadingPage == false
          ? QuestionContainer(
              key: ValueKey<int>(controller.questionCount.value),
              questionInstance: controller.currentInstance!,
              classrooms: controller.classroom,
            )
          : Container(),
    );
  }

  /// For Phone
  ///
  Widget _phoneBody(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: _buildLeftPanel(),
        ),
        AspectRatio(
          aspectRatio: 1.3,
          child: Container(child: _questionPanel()),
        ),
        Expanded(
          flex: 2,
          child: _buildPhoneRightPanel(context),
        ),
      ],
    );
  }

  Widget _buildLeftPanel() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.darkBlue,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(),
          Obx(() => PauseButton(
                isPaused: controller.isPausedManually.value,
                onTap: () {
                  if (!controller.isAnswered) {
                    controller.manualPause();
                    showAlertDialog();
                  }
                },
              )),
          Obx(
            () => controller.hasQSound.value
                ? MaterialButton(
                    onPressed: () {
                      controller.qInitSound();
                    },
                    padding: EdgeInsets.zero,
                    height: 44,
                    minWidth: 44,
                    child: const Icon(
                      Icons.volume_up,
                      color: Colors.white,
                      size: 44,
                    ),
                  )
                : Container(),
          )
        ],
      ),
    );
  }

  showAlertDialog() async {
    Get.dialog(
      AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Quiz Paused",
              style: TextStyle(
                  fontSize: 28,
                  color: Color(0xff015ECC),
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
            Countdown(
                countdownController: controller.countdownController,
                builder: (_, Duration time) {
                  return Text(
                    'Duration ${time.inMinutes % 60 < 10 ? "0${time.inMinutes % 60}" : time.inMinutes % 60} : ${time.inSeconds % 60 < 10 ? "0${time.inSeconds % 60}" : time.inSeconds % 60}',
                    style: const TextStyle(fontSize: 20),
                  );
                }),
            const SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.manualPlay();
                  },
                  child: Container(
                    width: 80,
                    height: 45,
                    decoration: BoxDecoration(
                        color: const Color(0xff949398),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Center(
                        child: Text(
                      "Cancel",
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    controller.closeQuiz();
                    Navigator.of(Get.overlayContext!).pop();
                    controller.closeQuiz();
                    controller.moveToKidsDashboard();
                  },
                  child: Container(
                    width: 80,
                    height: 45,
                    decoration: BoxDecoration(
                        color: const Color(0xffFD5E09),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Center(
                        child: Text(
                      "Quit",
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                )
              ],
            )
          ],
        ),
        backgroundColor: AppColors.white,
      ),
      barrierDismissible: false,
    );
  }

  Widget _buildPhoneRightPanel(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Container(
        decoration: const BoxDecoration(
          color: AppColors.darkBlue,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              width: 100.w *
                  (ScreenHelpers.isMobile
                      ? ((constraints.maxHeight / 411.5) * 0.07)
                      : (((constraints.maxWidth) / 1297.7) * 0.035)),
              child: RotatedBox(
                quarterTurns: -1,
                child: Obx(
                  () => SizedBox(
                    height: double.infinity,
                    width: double.infinity,
                    child: _timeProgressView(),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Obx(
                  () => StarStatusWidget(
                    star: EnumAnswerStatus.none,
                    value: controller.totalCount.value,
                  ),
                ),
                Obx(
                  () => StarStatusWidget(
                    star: EnumAnswerStatus.success,
                    value: controller.cumulativeScore.value,
                  ),
                ),
                Obx(
                  () => StarStatusWidget(
                    star: EnumAnswerStatus.failed,
                    value: controller.wrongCount.value,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPadTopPanel() {
    final con = controller;
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        height: 32,
        decoration: const BoxDecoration(
          color: AppColors.darkBlue,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Obx(
              () => Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 100.w *
                      (ScreenHelpers.isMobile
                          ? ((constraints.maxHeight / 411.5) * 0.07)
                          : (((constraints.maxWidth) / 1297.7) * 0.035)),
                  width: double.infinity,
                  child: _timeProgressView(),
                ),
              ),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              right: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Obx(
                    () => StarStatusWidget(
                      star: EnumAnswerStatus.none,
                      value: con.totalCount.value,
                    ),
                  ),
                  Obx(
                    () => StarStatusWidget(
                      star: EnumAnswerStatus.success,
                      value: con.cumulativeScore.value,
                    ),
                  ),
                  Obx(
                    () => StarStatusWidget(
                      star: EnumAnswerStatus.failed,
                      value: con.wrongCount.value,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timeProgressView() {
    return Opacity(
      opacity: controller.isTimerHidden.value ? 0.01 : 1,
      child: TimerAnimation(
        timer: controller.progress.value * 100,
      ),
    );
  }
}

class QuestionContainer extends StatelessWidget {
  final QuestionInstance questionInstance;
  final Classrooms classrooms;

  const QuestionContainer({
    Key? key,
    required this.questionInstance,
    required this.classrooms,
  }) : super(key: key);

  @override
  Widget build(Object context) {
    //
    Map<String, dynamic> bodyMap = {
      "10": (submitAnswer, questionInstance) {
        return Question10Body(
          onTap: submitAnswer,
        );
      },
      "11": (submitAnswer, questionInstance) {
        return Question11Body(
          onTap: submitAnswer,
        );
      },
      "12": (submitAnswer, questionInstance) {
        return Question12Body(
          onCompleted: submitAnswer,
          controller: Question12Controller(
            questionInstance: questionInstance,
            template: classrooms.getCourseTemplate(),
          ),
        );
      },
      "13": (submitAnswer, questionInstance) {
        return Question13Body(
          onTap: submitAnswer,
        );
      },
      "20": (submitAnswer, questionInstance) {
        return Question20Body(
          onCompleted: submitAnswer,
        );
      },
      "21": (submitAnswer, questionInstance) {
        return Question21Body(
          onCompleted: submitAnswer,
        );
      },
      "22": (submitAnswer, questionInstance) {
        return Question22Body(
          onCompleted: submitAnswer,
        );
      },
      "30": (submitAnswer, questionInstance) {
        return Question30Body(
          onTap: submitAnswer,
          controller: Question30Controller(
            questionInstance: questionInstance,
            template: classrooms.getCourseTemplate(),
          ),
        );
      },
      "40": (submitAnswer, questionInstance) {
        return Question40Body(
          onTap: submitAnswer,
          controller: Question40Controller(
            questionInstance: questionInstance,
            template: classrooms.getCourseTemplate(),
          ),
        );
      },
      "50": (submitAnswer, questionInstance) {
        return Question50Body(
          onTap: submitAnswer,
          controller: Question50Controller(
            questionInstance: questionInstance,
            template: classrooms.getCourseTemplate(),
          ),
        );
      },
      "51": (submitAnswer, questionInstance) {
        return Question51Body(
          onCompleted: submitAnswer,
          // hiddenAnswerIndex: 0,
          //  questions: [],
        );
      },
      "60": (submitAnswer, questionInstance) {
        return Question60Body(
          onCompleted: submitAnswer,
          questionInstance: questionInstance,
          classrooms: classrooms,
        );
      },
      "70": (submitAnswer, questionInstance) {
        return Question70Body(
          onCompleted: submitAnswer,
        );
      },
      "100": (submitAnswer, questionInstance) {
        return Question100Body(
            submitAnswer: submitAnswer, questionInstance: questionInstance);
      },
      "110": (submitAnswer, questionInstance) {
        return QuestionMathBody(
          submitAnswer: submitAnswer,
          questionInstance: questionInstance,
        );
      },
      "120": (submitAnswer, questionInstance) {
        return QuestionMathBody(
          submitAnswer: submitAnswer,
          questionInstance: questionInstance,
        );
      },
      "130": (submitAnswer, questionInstance) {
        return QuestionMathBody(
          submitAnswer: submitAnswer,
          questionInstance: questionInstance,
        );
      },
    };

    final questionController = Get.find<QuestionController>();

    // IMPORTANT to update and not dispose this QuestionController.
    if (questionInstance.typeId != "30" &&
        questionInstance.typeId != "40" &&
        questionInstance.typeId != "50") {
      questionController.setQuestionInstance(questionInstance);
    }

    final quizController = Get.find<QuizController>();
    // questionInstance is a required parameter for some qt's.

    Widget? body = bodyMap[questionInstance.typeId](
        quizController.submitAnswer, questionInstance);

<<<<<<< HEAD
    return body ?? Text(
            AppStrings.nullBody.tr,
            style: const TextStyle(color: Colors.white, fontSize: 24),
          );
=======
    return body ??
        Text(
          AppStrings.nullBody.tr,
          style: const TextStyle(color: Colors.white, fontSize: 24),
        );
>>>>>>> review
  }
}
