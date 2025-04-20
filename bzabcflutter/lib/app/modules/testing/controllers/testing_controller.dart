import 'dart:async';
import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:get/get.dart';

class TestingController extends BaseController {
  // Classrooms classroom = Get.arguments['classroom'];
  // Presentation movie = Get.arguments['presentation'];
  // Lesson? lesson = Get.arguments['lesson'];
  // Unit? unit = Get.arguments['unit'];
  String? movieFile;
  Future? loader;

  // VideoPlayerController? videoController;
  // BetterPlayerController? betterPlayerController;

  RxBool isPlaying = false.obs;
  RxBool fullScreen = false.obs;
  var positionValue = const Duration(milliseconds: 0).obs;
  var progress = 0.0.obs;
  RxBool noMute = true.obs;
  RxBool isInitialized = false.obs;

  RxString mins = "".obs;
  RxString secs = "".obs;

<<<<<<< HEAD
  // ignore: prefer_typing_uninitialized_variables
  var _onUpdateControllerTime;
=======
>>>>>>> review

  @override
  void onClose() {
    // if (betterPlayerController?.hasListeners ?? false) {}

    // betterPlayerController?.pause();
    // betterPlayerController?.dispose();

    // betterPlayerController = null;
    isPlaying.close();
    fullScreen.close();
    positionValue.close();
    progress.close();
    noMute.close();
    isInitialized.close();
    mins.close();
    secs.close();

    super.onClose();
  }

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();
    movieFile =
        "https://d3q0sn0d4pn16a.cloudfront.net/movies/540/1482289715.mp4";
    //classroom.getCourseTemplate().urlForMovie(movie.presentationFile);

    // BetterPlayerDataSource betterPlayerDataSource =
    //     BetterPlayerDataSource(BetterPlayerDataSourceType.network, movieFile!);
    // betterPlayerController = BetterPlayerController(BetterPlayerConfiguration(),
    //     betterPlayerDataSource: betterPlayerDataSource);

    // loader = Get.find<AssetCache>().fetchMovie(movieFile!);
    // if (movieFile != null) {
    //   betterPlayerController = betterPlayerController!
    //     ..initialize().then((_) {
    //       // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.

    //       isInitialized.value = true;
    //     });
    //   betterPlayerController?.play();
    //   betterPlayerController?.addListener(_onControllerUpdate);
    // }
  }

  String convertTwo(int value) {
    return value < 10 ? "0$value" : "$value";
  }

}
