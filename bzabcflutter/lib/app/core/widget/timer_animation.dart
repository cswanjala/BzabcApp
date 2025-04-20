import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class TimerAnimation extends StatefulWidget {
  final double? timer;
  const TimerAnimation({
    super.key,
    this.timer,
  });

  @override
  _TimerAnimationState createState() => _TimerAnimationState();
}

class _TimerAnimationState extends AppScreenState<TimerAnimation> {
  SMIInput<double>? _inputControl;
  bool loading = true;

  late Artboard _riveArtboard;
  // final GamePlayController _gamePlayController = Get.put(GamePlayController());

  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      rootBundle
          .load(Device.screenType == ScreenType.mobile
              ? RiveFiles.horizontalTimerMedium
              : RiveFiles.horizontalTimerSmall)
          .then(
        (data) async {
          final file = RiveFile.import(data);

          final artboard = file.mainArtboard;
          final controller =
              StateMachineController.fromArtboard(artboard, 'State Machine');
          if (controller != null) {
            controller.inputs.any((element) {
              return true;
            });
            artboard.addController(controller);

            _inputControl = controller.findInput('high')!;
          }
          setState(() {
            _riveArtboard = artboard;
            loading = false;
          });
        },
      );
    });
  }

  @override
  void didUpdateWidget(covariant TimerAnimation oldWidget) {
    double timerValue = widget.timer ?? 0;
    if (_inputControl != null &&
        timerValue != oldWidget.timer &&
        widget.timer! >= 0 &&
        widget.timer! <= 100) {
      setState(() {
        _inputControl!.value = timerValue;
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
      child: loading == true
          ? Container()
          : Rive(
              fit: BoxFit.cover,
              antialiasing: false,
              artboard: _riveArtboard,
            ),
    );
  }
}
