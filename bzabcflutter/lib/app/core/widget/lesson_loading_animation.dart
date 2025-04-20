import 'dart:async';

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

import '../../data/model/template/templatedata.dart';

class LessonLoadingAnimation extends StatefulWidget {
  const LessonLoadingAnimation({
    super.key,
    required this.lesson,
    required this.unitLessonInfo,
    required this.isComplete,
  });

  final Lesson? lesson;
  final String unitLessonInfo;
  final bool isComplete;

  @override
  _LessonLoadingAnimationState createState() => _LessonLoadingAnimationState();
}

class _LessonLoadingAnimationState
    extends AppScreenState<LessonLoadingAnimation> {
  SMIInput<bool>? _inputControl;
  bool loading = true;

  late Artboard _riveArtboard;
  bool infoOpened = false;
  double get _infoViewHeight {
    return 47.5.h;
  }

  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      rootBundle.load(RiveFiles.lesson_loading_screen).then(
        (data) async {
          final file = RiveFile.import(data);

          final artboard = file.mainArtboard;
          final controller =
              StateMachineController.fromArtboard(artboard, 'SM_lesson_load');
          if (controller != null) {
            controller.inputs.any((element) {
              return true;
            });
            artboard.addController(controller);
            _inputControl = controller.findInput('isComplete')!;
          }
          setState(() {
            _riveArtboard = artboard;
            loading = false;
          });
        },
      );
    });

    _startLessonInfoAnimation();
  }

  @override
  void didUpdateWidget(covariant LessonLoadingAnimation oldWidget) {
    if (widget.isComplete != oldWidget.isComplete) {
      setState(() {
        if (_inputControl != null) {
          if (widget.isComplete) {
            _toggleRiveComplete();
          } else {
            _inputControl!.value = false;
          }
        }

        if (widget.isComplete) {
          infoOpened = false;
        }
      });
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    if (_inputControl != null) {
      _inputControl!.controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: loading == true ? Container() : riveView());
  }

  Widget riveView() {
    return Stack(
      children: [
        Rive(
          fit: BoxFit.cover,
          antialiasing: false,
          artboard: _riveArtboard,
        ),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 1000),
          opacity: infoOpened ? 1 : 0,
          child: _lessonInfoView(),
        ),
      ],
    );
  }

  Widget _lessonInfoView() {
    const aspect = 1.577;
    final width = _infoViewHeight * aspect;
    final containerOffsetX = 0.032 * width;
    final headerHeight = 0.273 * _infoViewHeight;
    final bodyHeight = _infoViewHeight - headerHeight;
    final bodyOffsetY = 0.09 * bodyHeight;
    const bodyNumberOfLines = 5;
    final bodyTextHeight = (bodyHeight - 2 * bodyOffsetY) / bodyNumberOfLines;

    return Container(
      height: _infoViewHeight,
      margin: EdgeInsets.only(left: 0.5 * (100.w - width) + containerOffsetX),
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 0.065 * width),
        child: Column(
          children: [
            SizedBox(
              height: headerHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(widget.lesson?.lessonName ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 0.33 * headerHeight,
                      )),
                  SizedBox(
                    height: 0.055 * headerHeight,
                  ),
                  Text(widget.unitLessonInfo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w500,
                        fontSize: 0.28 * headerHeight,
                      )),
                ],
              ),
            ),
            SizedBox(
              height: 0.5 * bodyOffsetY,
            ),
            Text(
              widget.lesson?.lessonDescription ?? "",
              maxLines: bodyNumberOfLines,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textColorGreyDark,
                fontWeight: FontWeight.bold,
                fontSize: 0.6 * bodyTextHeight,
                height: 1.8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _startLessonInfoAnimation() {
    Timer(const Duration(milliseconds: 2100), () {
      setState(() {
        infoOpened = true;
      });
    });
  }

  _toggleRiveComplete() {
    Timer(const Duration(milliseconds: 700), () {
      setState(() {
        _inputControl!.value = true;
      });
    });
  }
}
