import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/widget/lesson_loading_animation.dart';
import 'package:bzabcflutter/app/modules/movie/controllers/movie_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/index.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:video_player/video_player.dart';

class MovieScreen extends BaseView<MovieController> {
  MovieScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Obx(
          () => controller.isLoadingAnimationPresented.value
          ? _loadingAnimationView()
          : _playerContent(context),
    );
  }

  Widget _loadingAnimationView() {
    return LessonLoadingAnimation(
      lesson: controller.lesson,
      unitLessonInfo: controller.unitLessonInfo,
      isComplete: controller.setCompletedLoadingAnimation.value,
    );
  }

  Widget _playerContent(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: [
        Align(
          alignment: Alignment.center,
          child: _playView(context),
        ),
<<<<<<< HEAD
        Obx(() {
          return AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            bottom: !controller.isControlsHidden.value
                ? 0
                : isMobile
                    ? -80
                    : -95,
            curve: Curves.easeInCubic,
            width: 100.w,
            child: Container(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(.7),
                    ])),
                child: _controlView(context)),
          );
        }),
        Obx(() {
          return AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            top: !controller.isControlsHidden.value
                ? 0
                : isMobile
                    ? -80
                    : -95,
            curve: Curves.easeInCubic,
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: FloatingActionButton(
                key: const Key("close"),
                onPressed: () {
                  controller.stopVideo();
                  Get.back();
                },
                child: const Icon(
                  Icons.close,
                ),
=======
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          bottom: !controller.isControlsHidden.value
              ? 0
              : isMobile
              ? -80
              : -95,
          curve: Curves.easeInCubic,
          width: 100.w,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(.7),
                ],
>>>>>>> review
              ),
            ),
            child: _controlView(context),
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          top: !controller.isControlsHidden.value
              ? 0
              : isMobile
              ? -80
              : -95,
          curve: Curves.easeInCubic,
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: FloatingActionButton(
              key: const Key("close"),
              onPressed: () {
                controller.stopVideo();
                Get.back();
              },
              child: const Icon(
                Icons.close,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _playView(BuildContext context) {
    return Obx(() {
      if (controller.isInitialized.value) {
        return GestureDetector(
          onTap: () {
            // Toggle visibility of controls on tap
            controller.isControlsHidden.toggle();
          },
          child: SizedBox.expand(
            child: FittedBox(
              fit: controller.fullScreen.value ? BoxFit.fitHeight : BoxFit.contain,
              child: SizedBox(
                width: controller.videoController?.value.size.width ?? 0,
                height: controller.videoController?.value.size.height ?? 0,
                child: VideoPlayer(controller.videoController!),
              ),
            ),
          ),
        );
      } else {
        return const AspectRatio(
          aspectRatio: 16 / 9,
          child: Center(
            child: Text(
              "Preparing...",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        );
      }
    });
  }

  Widget _controlView(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 10,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.red[700],
              inactiveTrackColor: Colors.red[100],
              trackShape: const RoundedRectSliderTrackShape(),
              trackHeight: 5.0,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12.0),
              thumbColor: Colors.redAccent,
              overlayColor: Colors.red.withAlpha(32),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 28.0),
              tickMarkShape: const RoundSliderTickMarkShape(),
              activeTickMarkColor: Colors.red[700],
              inactiveTickMarkColor: Colors.red[100],
              valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
              valueIndicatorColor: Colors.redAccent,
              valueIndicatorTextStyle: const TextStyle(
                color: Colors.white,
              ),
            ),
            child: Obx(
                  () => controller.isInitialized.value
                  ? Slider(
                value: max(0, min(controller.progress.value * 100, 100)),
                min: 0,
                max: 100,
                divisions: 100,
                label: controller.videoController!.value.position
                    .toString()
                    .split(".")[0],
                onChanged: (value) {
                  controller.resetHideControlsElapsedTime();
                  controller.progress.value = value * 0.01;
                },
                onChangeStart: (value) {
                  controller.progress.value = value * 0.01;
                  controller.videoController?.pause();
                },
                onChangeEnd: (value) {
                  final duration =
                      controller.videoController?.value.duration;
                  if (duration != null) {
                    var newValue = max(0, min(value, 99)) * 0.01;
                    var millis =
                    (duration.inMilliseconds * newValue).toInt();
                    controller.videoController
                        ?.seekTo(Duration(milliseconds: millis));
                    controller.videoController?.play();
                  }
                },
              )
                  : Container(),
            ),
          ),
        ),
        Container(
          height: 45,
          padding: const EdgeInsets.only(bottom: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    final newVolume = controller.noMute.value ? 0.0 : 1.0;
                    controller.videoController?.setVolume(newVolume);
                    controller.noMute.toggle();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 12,
                      top: 12.0,
                    ),
                    child: Container(
<<<<<<< HEAD
                      decoration:
                          const BoxDecoration(shape: BoxShape.circle, boxShadow: [
                        BoxShadow(
                          offset: Offset(0.0, 0.0),
                          blurRadius: 4.0,
                          color: Color.fromARGB(50, 0, 0, 0),
                        ),
                      ]),
=======
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0.0, 0.0),
                            blurRadius: 4.0,
                            color: Color.fromARGB(50, 0, 0, 0),
                          ),
                        ],
                      ),
>>>>>>> review
                      child: Obx(
                            () => Icon(
                          controller.noMute.value
                              ? Icons.volume_up
                              : Icons.volume_off,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
<<<<<<< HEAD
              TextButton(
                onPressed: () async {},
                child: const Icon(
=======
              IconButton(
                onPressed: () {
                  controller.rewindVideo(3); // Rewind 3 seconds
                },
                icon: const Icon(
>>>>>>> review
                  Icons.fast_rewind,
                  size: 36,
                  color: Colors.white,
                ),
              ),
              Obx(
                    () => IconButton(
                  onPressed: () {
                    if (controller.isPlaying.value) {
                      controller.pauseVideo();
                      showAlertDialog();
                    } else {
                      controller.playVideo();
                    }
                  },
                  icon: Icon(
                    controller.isPlaying.value ? Icons.pause : Icons.play_arrow,
                    size: 36,
                    color: Colors.white,
                  ),
                ),
              ),
<<<<<<< HEAD
              TextButton(
                onPressed: () async {},
                child: const Icon(
=======
              IconButton(
                onPressed: () {
                  controller.forwardVideo(3); // Forward 3 seconds
                },
                icon: const Icon(
>>>>>>> review
                  Icons.fast_forward,
                  size: 36,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () {
                  controller.moveToQuestionScreen();
                },
<<<<<<< HEAD
                child: const Icon(
=======
                icon: const Icon(
>>>>>>> review
                  Icons.skip_next_outlined,
                  size: 36,
                  color: Colors.white,
                ),
              ),
              Obx(
                    () => IconButton(
                  onPressed: () {
                    controller.fullScreen.value = !controller.fullScreen.value;
                  },
                  icon: Icon(
                    controller.fullScreen.value
                        ? Icons.fullscreen_exit
                        : Icons.fullscreen,
                    size: 36,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                width: 80,
                padding: const EdgeInsets.only(top: 15.0, left: 12),
                child: Obx(
                      () => Text(
                    "${controller.mins.value}:${controller.secs.value}",
<<<<<<< HEAD
                    style: const TextStyle(color: Colors.white, shadows: <Shadow>[
                      Shadow(
                        offset: Offset(0.0, 1.0),
                        blurRadius: 4.0,
                        color: Color.fromARGB(150, 0, 0, 0),
                      )
                    ]),
=======
                    style: const TextStyle(
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          offset: Offset(0.0, 1.0),
                          blurRadius: 4.0,
                          color: Color.fromARGB(150, 0, 0, 0),
                        ),
                      ],
                    ),
>>>>>>> review
                  ),
                ),
              ),
            ],
          ),
        ),
        ThemeHelper.verticalSpaceRegular,
      ],
    );
  }

  @override
  Color pageBackgroundColor() {
    return AppColors.black;
  }

  @override
  bool safeArea() {
    return false;
  }

  void showAlertDialog() async {
    controller.startCountDonw();
    if (controller.countdownController == null) {
      return;
    }
    final countdownController = controller.countdownController!;

    Get.dialog(
      AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Paused",
              style: TextStyle(
                fontSize: 28,
                color: Color(0xff015ECC),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Countdown(
<<<<<<< HEAD
                countdownController: countdownController,
                builder: (_, Duration time) {
                  return Text(
                    'Duration ${time.inMinutes % 60 < 10 ? "0${time.inMinutes % 60}" : time.inMinutes % 60} : ${time.inSeconds % 60 < 10 ? "0${time.inSeconds % 60}" : time.inSeconds % 60}',
                    style: const TextStyle(fontSize: 20),
                  );
                }),
=======
              countdownController: countdownController,
              builder: (_, Duration time) {
                return Text(
                  'Duration ${time.inMinutes % 60 < 10 ? "0${time.inMinutes % 60}" : time.inMinutes % 60} : ${time.inSeconds % 60 < 10 ? "0${time.inSeconds % 60}" : time.inSeconds % 60}',
                  style: const TextStyle(fontSize: 20),
                );
              },
            ),
>>>>>>> review
            const SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.stopCountDown();
                    controller.playVideo();
                  },
                  child: Container(
                    width: 80,
                    height: 45,
                    decoration: BoxDecoration(
<<<<<<< HEAD
                        color: const Color(0xff949398),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Center(
                        child: Text(
                      "Cancel",
                      style: TextStyle(color: Colors.white),
                    )),
=======
                      color: const Color(0xff949398),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
>>>>>>> review
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    controller.stopCountDown();
                    controller.moveToKidsDashboard();
                  },
                  child: Container(
                    width: 80,
                    height: 45,
                    decoration: BoxDecoration(
<<<<<<< HEAD
                        color: const Color(0xffFD5E09),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Center(
                        child: Text(
                      "Quit",
                      style: TextStyle(color: Colors.white),
                    )),
=======
                      color: const Color(0xffFD5E09),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        "Quit",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
>>>>>>> review
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }
}
