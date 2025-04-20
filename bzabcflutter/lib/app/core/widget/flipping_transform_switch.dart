import 'dart:math';

import 'package:flutter/material.dart';

import 'package:screen_layout/screen_layout.dart';

class FlippingTransformSwitch extends StatefulWidget {
  final Color color;
  final Color backgroundColor;
  final String leftLabel;
  final String rightLabel;
  final Function(bool isLeftActive) onChanged;
  final bool workAsNavigator;
  final double borderWidth;

  final double height;
  final double width;
  final Color? activateTextColor;

  const FlippingTransformSwitch({
    super.key,
    required this.color,
    required this.backgroundColor,
    required this.leftLabel,
    required this.rightLabel,
    required this.height,
    required this.width,
    required this.onChanged,
    this.activateTextColor,
    this.borderWidth = 4,
    this.workAsNavigator = false,
  });

  @override
  _FlippingTransformSwitchState createState() =>
      _FlippingTransformSwitchState();
}

class _FlippingTransformSwitchState extends State<FlippingTransformSwitch>
    with TickerProviderStateMixin {
  final double _maxTiltAngle = pi / 6;

  late AnimationController _flipController;
  late Animation _tiltAnimation;
  late double _directionMultiplier = 1;
  late AnimationController _tiltController;

  @override
  void initState() {
    super.initState();

    _tiltController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      reverseDuration: const Duration(milliseconds: 1500),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _tiltController.reverse();
        }
      });
    _tiltAnimation = CurvedAnimation(
        parent: _tiltController,
        curve: Curves.easeOut,
        reverseCurve: Curves.elasticOut.flipped);

    _flipController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  }

  @override
  void dispose() {
<<<<<<< HEAD
    //
=======
    // : implement dispose
>>>>>>> review
    _tiltController.dispose();
    _flipController.dispose();
    super.dispose();
  }


  void _flipSwitch({bool loop = false}) {
    if (_flipController.isCompleted) {
      _directionMultiplier = -1;
      _tiltController.forward().then((value) {
        loop ? _tiltController.reverse() : null;
      });

      _flipController.reverse().then((value) {
        loop ? _flipController.forward() : null;
      });

      widget.onChanged.call(false);
    } else {
      _directionMultiplier = 1;
      _tiltController.forward().then((value) {
        loop ? _tiltController.reverse() : null;
      });

      _flipController.forward().then((value) {
        loop ? _flipController.reverse() : null;
      });

      widget.onChanged.call(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _tiltAnimation,
      builder: (context, tabs) {
        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(
                _tiltAnimation.value * _maxTiltAngle * _directionMultiplier),
          alignment: const FractionalOffset(0.5, 1.0),
          child: tabs,
        );
      },
      child: Stack(
        children: [
          _buildTabsBackground(),
          AnimatedBuilder(
              animation: _flipController,
              builder: (context, child) {
                return
                    // onTap: widget.workAsNavigator
                    //     ? () => _flipSwitch(loop: true)
                    //     : null,
                    _buildFlippingSwitch(
                  _flipController.value * pi,
                );
              }),
        ],
      ),
    );
  }

  Widget _buildTabsBackground() {
    return GestureDetector(
      child: Container(
        padding: EdgeInsets.symmetric(vertical:ScreenHelpers.isMobile ? 1.7.h : 1.4.h),
        width: widget.width,
        // height: widget.height,
        decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(width: widget.borderWidth, color: widget.color)),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  widget.leftLabel,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: ScreenHelpers.isMobile ? 12 : 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  widget.rightLabel,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: ScreenHelpers.isMobile ? 12 : 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlippingSwitch(double angle) {
    final isLeft = angle > (pi / 2);
    final transformAngle = isLeft ? angle - pi : angle;
    return Positioned(
      top: 0,
      bottom: 0,
      right: isLeft ? null : 0,
      left: isLeft ? 0 : null,
      child: Transform(
        alignment:
            isLeft ? const FractionalOffset(1.0, 1.0) : const FractionalOffset(0.0, 1.0),
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.002)
          ..rotateY(transformAngle),
        child: GestureDetector(
          onTap: _flipSwitch,
          child: Container(
            width: widget.width / 2,
            height: widget.height,
            decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.only(
                  topRight: isLeft ? Radius.zero : const Radius.circular(32),
                  bottomRight: isLeft ? Radius.zero : const Radius.circular(32),
                  topLeft: !isLeft ? Radius.zero : const Radius.circular(32),
                  bottomLeft: !isLeft ? Radius.zero : const Radius.circular(32),
                )),
            child: Center(
              child: Text(
                isLeft ? widget.leftLabel : widget.rightLabel,
                style: TextStyle(
                  color: widget.activateTextColor ?? widget.backgroundColor,
                  fontSize: ScreenHelpers.isMobile ? 12 : 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
