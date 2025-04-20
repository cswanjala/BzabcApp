import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/countdown_controller.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class MovieController extends BaseController
    with GetSingleTickerProviderStateMixin {
  Classrooms classroom = Get.arguments['classroom'];
  Presentation movie = Get.arguments['presentation'];
  Lesson? lesson = Get.arguments['lesson'];
  Unit? unit = Get.arguments['unit'];
  String? movieFile;
  Future? loader;

  RxBool top = false.obs;

  Offset offset = Offset.zero;

  VideoPlayerController? videoController;

  RxBool isPlaying = false.obs;
  RxBool fullScreen = false.obs;
  RxBool isControlsHidden = false.obs;
  Duration? _duration;
  var positionValue = const Duration(milliseconds: 0).obs;
  var progress = 0.0.obs;
  RxBool noMute = true.obs;
  RxBool isInitialized = false.obs;
  RxBool isLoadingAnimationPresented = false.obs;
  RxBool setCompletedLoadingAnimation = false.obs;

  RxString mins = "".obs;
  RxString secs = "".obs;
  int _playbackUpdatesCountWhenControlsVisible = 0;
  int _onUpdateControllerTime = 0;

  static const double onupdateControllerTimestep = 0.5;
  static const double hideControlsElapsedTime = 3.0;

  CountdownController? countdownController;
  bool _isClosed = false;
  String get unitLessonInfo {
    if (unit != null) {
      return 'Unit ${classroom.getCourseTemplate().courseUnits.indexWhere((unitElement) => unitElement.unitId == unit!.unitId) + 1}, Lesson ${unit!.lessons.indexWhere((lessonElement) => lessonElement.lessonId == lesson?.lessonId) + 1}';
    }
    return "";
  }

  @override
  void dispose() {
    videoController?.dispose();
    countdownController?.dispose();
    super.dispose();
  }

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    _isClosed = true;
    stopVideo();
    videoController = null;
    isPlaying.close();
    fullScreen.close();
    isControlsHidden.close();

    positionValue.close();
    progress.close();
    noMute.close();
    isInitialized.close();
    mins.close();
    secs.close();
    isLoadingAnimationPresented.close();
    setCompletedLoadingAnimation.close();

    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    movieFile =
        classroom.getCourseTemplate().urlForMovie(movie.presentationFile);

    _startLoadingAnimation();

    CacheManager(
      Config(
        movie.presentationFile,
        stalePeriod: const Duration(days: 30),
        maxNrOfCacheObjects: 200,
        repo:
            JsonCacheInfoRepository(databaseName: movie.presentationFile),
        fileService: HttpFileService(),
      ),
    ).getSingleFile(movieFile!).then((value) {
      if (_isClosed) {
        return;
      }
      videoController = VideoPlayerController.file(
        value,
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: true,
        ),
      )..initialize().then((_) {
          // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
          isInitialized.value = true;
          _onControllerUpdate();
        });

      videoController?.addListener(_onControllerUpdate);
    });
  }

  _startLoadingAnimation() async {
    if (isLoadingAnimationPresented.value) return;

    isLoadingAnimationPresented.value = true;

    await Future.delayed(const Duration(milliseconds: 5000));

    setCompletedLoadingAnimation.value = true;

    await Future.delayed(const Duration(milliseconds: 2700));
    isLoadingAnimationPresented.value = false;
    videoController?.play();
  }

  String convertTwo(int value) {
    return value < 10 ? "0$value" : "$value";
  }

  toggleControls() {
    isControlsHidden.toggle();
  }

  playVideo() {
    if (videoController == null || isPlaying.value) {
      return;
    }

    isControlsHidden.value = false;
    isPlaying.value = true;
    videoController!.play();
  }

  pauseVideo() {
    isPlaying.value = false;
    videoController?.pause();
    isControlsHidden.value = true;
  }

  stopVideo() {
    videoController?.pause();
    videoController?.removeListener(_onControllerUpdate);
  }

  resetHideControlsElapsedTime() {
    _playbackUpdatesCountWhenControlsVisible = 0;
  }

  _onControllerUpdate() async {
    if (videoController == null) {
      return;
    }

    final vController = videoController!;

    if (!vController.value.isInitialized) {
      return;
    }

    if (vController.value.duration <= vController.value.position) {
      if (lesson != null &&
          lesson!.quizzes != null &&
          lesson!.quizzes!.isNotEmpty) {
        Get.offNamed(
          Routes.question,
          arguments: {"lesson": lesson, "unit": unit, "classroom": classroom},
        );
      }
    }

    final now = DateTime.now().millisecondsSinceEpoch;
    if (_onUpdateControllerTime > now) {
      return;
    }

    _onUpdateControllerTime =
        now + (1000 * onupdateControllerTimestep).toInt();

    noMute.value = (videoController?.value.volume ?? 0) > 0;

    _duration ??= videoController?.value.duration;

    if (_duration == null) return;

    var position = await vController.position;
    positionValue.value = position ?? const Duration(milliseconds: 0);
    final playing = vController.value.isPlaying;

    progress.value = positionValue.value.inMilliseconds.ceilToDouble() /
        _duration!.inMilliseconds.ceilToDouble();

    final duration = _duration?.inSeconds ?? 0;
    final head = positionValue.value.inSeconds;

    final remained = max(0, duration - head);
    mins.value = convertTwo(remained ~/ 60.0);
    secs.value = convertTwo(remained % 60);

    isPlaying.value = playing;

    if (!isControlsHidden.value && positionValue.value.inSeconds > 0.5) {
      _playbackUpdatesCountWhenControlsVisible++;
      if (_playbackUpdatesCountWhenControlsVisible *
              onupdateControllerTimestep >=
          hideControlsElapsedTime) {
        isControlsHidden.value = true;
      }
    } else {
      _playbackUpdatesCountWhenControlsVisible = 0;
    }
  }

  startCountDonw() {
    countdownController = CountdownController(
        duration: const Duration(minutes: 5),
        onEnd: () {
          Navigator.of(Get.overlayContext!).pop();
          Get.back();
        })
      ..start();
  }

  stopCountDown() {
    Navigator.of(Get.overlayContext!).pop();
    countdownController?.stop();
    countdownController = null;
  }

  moveToKidsDashboard() {
    stopVideo();
    Navigator.popUntil(Get.context!, ModalRoute.withName(Routes.kidsDashboard));
  }

  moveToQuestionScreen() {
    stopVideo();
    if (lesson != null &&
        lesson!.quizzes != null &&
        lesson!.quizzes!.isNotEmpty) {
      Get.offNamed(
        Routes.question,
        arguments: {"lesson": lesson, "unit": unit, "classroom": classroom},
      );
    }
  }

  // Rewind video by specified seconds
  void rewindVideo(int secondsToRewind) {
    final Duration? currentPosition = videoController?.value.position;
    final Duration newPosition = currentPosition! - Duration(seconds: secondsToRewind);
    videoController?.seekTo(newPosition);
  }

  // Forward video by specified seconds
  void forwardVideo(int secondsToForward) {
    final Duration? currentPosition = videoController?.value.position;
    final Duration newPosition = currentPosition! + Duration(seconds: secondsToForward);
    videoController?.seekTo(newPosition);
  }
}
