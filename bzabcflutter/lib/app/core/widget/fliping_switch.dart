// ignore_for_file: unused_element

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:screen_layout/screen_layout.dart';

class FlippingSwitch extends StatefulWidget {
  final Color color;
  final Color backgroundColor;
  final String leftLabel;
  final String rightLabel;
  final Function(bool isLeftActive) onChanged;
  final bool workAsNavigator;

  final double height;
  final double width;

  const FlippingSwitch({
    super.key,
    required this.color,
    required this.backgroundColor,
    required this.leftLabel,
    required this.rightLabel,
    required this.height,
    required this.width,
    required this.onChanged,
    this.workAsNavigator = false,
  });

  @override
  _FlippingSwitchState createState() => _FlippingSwitchState();
}

class _FlippingSwitchState extends State<FlippingSwitch>
    with TickerProviderStateMixin {
  final double _maxTiltAngle = pi / 6;

  late AnimationController _flipController;
  late Animation _tiltAnimation;
  late double _directionMultiplier = 1;
  late AnimationController _tiltController;

  @override
  void initState() {
    super.initState();

<<<<<<< HEAD
=======

>>>>>>> review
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
=======
    // : implement dispose
>>>>>>> review
    _tiltController.dispose();
    _flipController.dispose();
    super.dispose();
  }

  void _jumpToMode(bool leftEnabled) {
    _flipController.value = leftEnabled ? 1.0 : 0.0;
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
              ..rotateY(
                  _tiltAnimation.value * _maxTiltAngle * _directionMultiplier),
            alignment: const FractionalOffset(0.5, 1.0),
            child: tabs,
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppButton(
              width: 100,
              shapeBorder: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      bottomLeft: Radius.circular(25))),
              color: widget.backgroundColor,
              child: Text(
                widget.leftLabel,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.0.sp,
                    fontWeight: FontWeight.bold),
              ),
              onTap: () {
                widget.onChanged.call(true);
              },
            ),
            AppButton(
              width: 100,
              color: widget.backgroundColor,
              shapeBorder: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(25),
                      bottomRight: Radius.circular(25))),
              child: Text(
                widget.rightLabel,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                widget.onChanged.call(false);
              },
            )
          ],
        ));
  }

  Widget _buildTabsBackground() {
    return GestureDetector(
      onTap: _flipSwitch,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(width: 3, color: widget.color)),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  widget.leftLabel,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  widget.rightLabel,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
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
                color: widget.backgroundColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
