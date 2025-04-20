// import 'dart:math';

// import 'package:bzabcflutter/app/core/base/base_view.dart';
// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/modules/testing/controllers/testing_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:screen_layout/screen_layout.dart';
// import 'package:video_player/video_player.dart';

// class TestingScreen extends BaseView<TestingController> {
//   @override
//   Widget body(BuildContext context) {
//     return Stack(
//       fit: StackFit.loose,
//       children: [
//         Align(
//           alignment: Alignment.center,
//           child: InkWell(
//             onTap: () async {
//               // if (controller.isPlaying.value) {
//               //   controller.isPlaying.value = false;
//               //   controller.betterPlayerController?.pause();
//               // } else {
//               //   controller.isPlaying.value = true;
//               //   controller.betterPlayerController?.play();
//               // }
//             },
//             child: _playView(context),
//             // Center(
//             //   child: _controller!.value.isInitialized
//             //       ? AspectRatio(
//             //           aspectRatio: _controller!.value.aspectRatio,
//             //           child: VideoPlayer(_controller!),
//             //         )
//             //       : Container(),
//             // ),
//           ),
//         ),
//         // Align(
//         //   alignment: Alignment.bottomCenter,
//         //   child: _controlView(context),
//         // ),
//         // Padding(
//         //   padding: const EdgeInsets.all(18.0),
//         //   child: FloatingActionButton(
//         //     key: Key("close"),
//         //     onPressed: () {
//         //       Get.back();
//         //     },
//         //     child: Icon(
//         //       Icons.close,
//         //     ),
//         //   ),
//         // ),
//       ],
//     );
//   }

//   _playView(BuildContext context) {
//     return Obx(() {
//       print(controller.betterPlayerController);
//       print(controller.isInitialized.value);
//       print('===========================');
//       return Container();
//       // if (controller.betterPlayerController != null &&
//       //     controller.isInitialized.value) {
//       // return AspectRatio(
//       //   aspectRatio: 100.w / 100.h,
//       //   // aspectRatio: controller.fullScreen.value
//       //   //     ? 100.w / 100.h
//       //   //     : controller
//       //   //         .betterPlayerController!.betterPlayerConfiguration.aspectRatio!,
//       //   // child: VideoPlayer(controller.videoController!),
//       //   child: BetterPlayer.network(
//       //     "https://d3q0sn0d4pn16a.cloudfront.net/movies/540/1482289715.mp4",
//       //     betterPlayerConfiguration: BetterPlayerConfiguration(
//       //       aspectRatio: 16 / 9,
//       //     ),
//       //   ),
//       // );
//       // } else {
//       //   return AspectRatio(
//       //     aspectRatio: 16 / 9,
//       //     child: Center(
//       //       child: Text(
//       //         "Preparing...",
//       //         style: TextStyle(fontSize: 20, color: Colors.white),
//       //       ),
//       //     ),
//       //   );
//       // }
//     });
//   }

//   Widget _controlView(BuildContext context) {
//     // final noMute = (controller.videoController?.value.volume ?? 0) > 0;
//     // final duration = _duration?.inSeconds ?? 0;
//     // final head = _position?.inSeconds ?? 0;

//     // final remained = max(0, duration - head);
//     // final mins = convertTwo(remained ~/ 60.0);
//     // final secs = convertTwo(remained % 60);

//     return SafeArea(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             height: 10,
//             // child: SliderTheme(
//             //   data: SliderTheme.of(context).copyWith(
//             //     activeTrackColor: Colors.red[700],
//             //     inactiveTrackColor: Colors.red[100],
//             //     trackShape: RoundedRectSliderTrackShape(),
//             //     trackHeight: 5.0,
//             //     thumbShape: RoundSliderThumbShape(enabledThumbRadius: 12.0),
//             //     thumbColor: Colors.redAccent,
//             //     overlayColor: Colors.red.withAlpha(32),
//             //     overlayShape: RoundSliderOverlayShape(overlayRadius: 28.0),
//             //     tickMarkShape: RoundSliderTickMarkShape(),
//             //     activeTickMarkColor: Colors.red[700],
//             //     inactiveTickMarkColor: Colors.red[100],
//             //     valueIndicatorShape: PaddleSliderValueIndicatorShape(),
//             //     valueIndicatorColor: Colors.redAccent,
//             //     valueIndicatorTextStyle: TextStyle(
//             //       color: Colors.white,
//             //     ),
//             //   ),
//             //   child: Obx(
//             //     () => Slider(
//             //       value: max(0, min(controller.progress.value * 100, 100)),
//             //       min: 0,
//             //       max: 100,
//             //       divisions: 100,
//             //       label: controller.betterPlayerController!.value.position
//             //           .toString()
//             //           .split(".")[0],
//             //       onChanged: (value) {
//             //         controller.progress.value = value * 0.01;
//             //       },
//             //       onChangeStart: (value) {
//             //         controller.progress.value = value * 0.01;
//             //         controller.betterPlayerController?.pause();
//             //       },
//             //       onChangeEnd: (value) {
//             //         final duration =
//             //             controller.betterPlayerController?.value.duration;
//             //         if (duration != null) {
//             //           var newValue = max(0, min(value, 99)) * 0.01;
//             //           var millis = (duration.inMilliseconds * newValue).toInt();
//             //           controller.betterPlayerController
//             //               ?.seekTo(Duration(milliseconds: millis));
//             //           controller.betterPlayerController?.play();
//             //         }
//             //       },
//             //     ),
//             //   ),
//             // ),
//           ),
//           Container(
//             height: 45,
//             padding: EdgeInsets.only(bottom: 5),
//             width: double.infinity,
//             decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                   Colors.transparent,
//                   Colors.black.withOpacity(.7),
//                 ])),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: 50,
//                   alignment: Alignment.centerRight,
//                   child: InkWell(
//                     onTap: () {
//                       if (controller.noMute.value) {
//                         controller.betterPlayerController?.setVolume(0);
//                       } else {
//                         controller.betterPlayerController?.setVolume(1);
//                       }
//                     },
//                     child: Padding(
//                       padding: EdgeInsets.only(
//                         right: 12,
//                         top: 12.0,
//                       ),
//                       child: Container(
//                         decoration:
//                             BoxDecoration(shape: BoxShape.circle, boxShadow: [
//                           BoxShadow(
//                             offset: Offset(0.0, 0.0),
//                             blurRadius: 4.0,
//                             color: Color.fromARGB(50, 0, 0, 0),
//                           ),
//                         ]),
//                         child: Obx(
//                           () => Icon(
//                             controller.noMute.value
//                                 ? Icons.volume_up
//                                 : Icons.volume_off,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 TextButton(
//                   onPressed: () async {},
//                   child: Icon(
//                     Icons.fast_rewind,
//                     size: 36,
//                     color: Colors.white,
//                   ),
//                 ),
//                 Obx(
//                   () => TextButton(
//                     onPressed: () async {
//                       if (controller.isPlaying.value) {
//                         controller.isPlaying.value = false;
//                         controller.betterPlayerController?.pause();
//                       } else {
//                         controller.isPlaying.value = true;
//                         controller.betterPlayerController?.play();
//                       }
//                     },
//                     child: Icon(
//                       controller.isPlaying.value
//                           ? Icons.pause
//                           : Icons.play_arrow,
//                       size: 36,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//                 TextButton(
//                   onPressed: () async {},
//                   child: Icon(
//                     Icons.fast_forward,
//                     size: 36,
//                     color: Colors.white,
//                   ),
//                 ),
//                 Obx(
//                   () => TextButton(
//                     onPressed: () async {
//                       controller.fullScreen.value =
//                           !controller.fullScreen.value;
//                     },
//                     child: Icon(
//                       controller.fullScreen.value
//                           ? Icons.fullscreen_exit
//                           : Icons.fullscreen,
//                       size: 36,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   width: 80,
//                   padding: const EdgeInsets.only(top: 15.0, left: 12),
//                   child: Obx(
//                     () => Text(
//                       "${controller.mins.value}:${controller.secs.value}",
//                       style: TextStyle(color: Colors.white, shadows: <Shadow>[
//                         Shadow(
//                           offset: Offset(0.0, 1.0),
//                           blurRadius: 4.0,
//                           color: Color.fromARGB(150, 0, 0, 0),
//                         )
//                       ]),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Color pageBackgroundColor() {
//     return AppColors.black;
//   }
// }
