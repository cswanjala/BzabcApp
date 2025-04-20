import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class TimerAnimation extends StatefulWidget {
  final double timer;
  const TimerAnimation({super.key, required this.timer});

  @override
  _TimerAnimationState createState() => _TimerAnimationState();
}

class _TimerAnimationState extends State<TimerAnimation> {
  SMIInput<double>? _inputControl;
  bool loading = true;

  Artboard? _riveArtboard;
  // final GamePlayController _gamePlayController = Get.put(GamePlayController());

  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    rootBundle
        .load(!ScreenHelpers.isMobile
            ? 'assets/rive/timer_animation/horizontal_timer_small.riv'
            : 'assets/rive/timer_animation/horizontal_timer_medium.riv')
        .then(
      (data) async {
        final file = RiveFile.import(data);

        final artBoard = file.mainArtboard;
        final controller =
            StateMachineController.fromArtboard(artBoard, 'State Machine');
        if (controller != null) {
          controller.inputs.any((element) {
            return true;
          });
          artBoard.addController(controller);

          _inputControl = controller.findInput('high');
        }
        setState(() {
          _riveArtboard = artBoard;
          loading = false;
        });
      },
    );
  }

  @override
  void didUpdateWidget(covariant TimerAnimation oldWidget) {
    if (widget.timer != oldWidget.timer) {
      if (widget.timer >= 0 && widget.timer <= 100) {
        setState(() {
          _inputControl!.value = double.parse(
              num.parse((widget.timer * 100).toStringAsFixed(2)).toString());
        });
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _inputControl!.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: loading == true
          ? Container()
          : Rive(
              fit: BoxFit.cover,
              antialiasing: false,
              artboard: _riveArtboard!,
            ),
    );
  }
}
