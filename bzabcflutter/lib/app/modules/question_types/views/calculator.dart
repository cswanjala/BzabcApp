// ignore_for_file: use_key_in_widget_constructors

import 'package:bzabcflutter/app/modules/question_types/controllers/calculator_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';

class CalculatorLayout extends StatelessWidget {
  final controller = Get.find<MathQuestionController>();

  @override
  Widget build(BuildContext context) {
    controller.inputString.value = '';
    return AspectRatio(
      aspectRatio: 0.825,
      child: Center(
        child: RiveAnimation.asset(
          'assets/rive/bzabc_calculator.riv',
          fit: BoxFit.contain,
          onInit: controller.onRiveInit,
        ),
      ),
    );
  }
}