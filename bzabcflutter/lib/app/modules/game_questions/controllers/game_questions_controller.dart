import 'dart:async';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/widget/star_animation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GamePlayController extends BaseController {
  RxInt firstValue = 1.obs;
  RxString operator = '+'.obs;
  RxInt secondValue = 1.obs;
  RxString userAnswer = ''.obs;
  RxInt correctAnsCount = 0.obs;
  RxInt wrongAnsCount = 0.obs;
  RxInt questionNumber = 1.obs;
  RxDouble timer = 0.0.obs;
  RxBool isTrueAns = true.obs;
  RxBool stopTimer = false.obs;
  int index = 0;
  RxString actualAns = ''.obs;
  GlobalKey yellowStarKey = GlobalKey();
  GlobalKey blueStarKey = GlobalKey();

  GlobalKey<StarAnimationState> starKey = GlobalKey();

  void getAns(String value) {
    userAnswer.value = '${userAnswer.value}$value';
  }



  void clearAns() => userAnswer.value = '';

  void deleteAns() => userAnswer.value.isNotEmpty
      ? userAnswer.value =
          userAnswer.value.substring(0, userAnswer.value.length - 1)
      : clearAns();

  void checkAns() {
    isTrueAns.value = userAnswer.value == actualAns.value;

    questionNumber++;
    stopTimer.value = true;

    //starKey.currentState.beginAnimation();
    Timer(const Duration(milliseconds: 2500), () {
      stopTimer.value = false;
      isTrueAns.value ? correctAnsCount.value++ : wrongAnsCount.value++;
      timer.value = 0.0;
      isTrueAns.value = true;
      nextQuestion();
    });
  }

  void countDown() {
    Timer(const Duration(milliseconds: 150), () {
      if (timer.value < 0.995) {
        // ignore: unrelated_type_equality_checks
        if (stopTimer == false) {
          timer.value += 0.005;
        }
        countDown();
      } else {
        checkAns();
        timer.value = 0.0;
        countDown();
      }
    });
  }

  void nextQuestion() {
    firstValue.value = questionList[index]['firstValue'];
    secondValue.value = questionList[index]['secondValue'];
    operator.value = questionList[index]['operator'];
    actualAns.value = questionList[index]['ans'];
    clearAns();
    questionList.length - 1 != index ? index++ : index = 0;
  }

  List questionList = [
    {
      'firstValue': 1,
      'operator': '+',
      'secondValue': 3,
      'ans': '4',
      'infoTitle': 'Adding with 1'
    },
    {
      'firstValue': 1,
      'operator': '+',
      'secondValue': 5,
      'ans': '6',
      'infoTitle': 'Adding with 1'
    },
    {
      'firstValue': 1,
      'operator': '+',
      'secondValue': 2,
      'ans': '3',
      'infoTitle': 'Adding with 1'
    },
    {
      'firstValue': 1,
      'operator': '+',
      'secondValue': 7,
      'ans': '8',
      'infoTitle': 'Adding with 1'
    },
  ];

  @override
  void onClose() {
    firstValue.close();
    operator.close();
    secondValue.close();
    userAnswer.close();
    correctAnsCount.close();
    wrongAnsCount.close();
    questionNumber.close();
    timer.close();
    isTrueAns.close();
    stopTimer.close();
    actualAns.close();

    super.onClose();
  }

   @override
  void onHidden() {
  }
}
