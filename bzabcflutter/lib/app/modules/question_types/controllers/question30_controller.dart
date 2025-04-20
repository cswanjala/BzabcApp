import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_30.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Question30Controller extends QuestionController {
  Question30Controller({
    required super.template,
    required QuestionInstance questionInstance,
  }) {
    setQuestionInstance(questionInstance);
    qInst = (questionInstance as Q30Instance);

    imageUrl = qInst.image;
    wordsImageUrl = qInst.wordbank;
    textEditingController = TextEditingController(text: '');
    textEditingController.addListener(onTyped);
    _updateCurrentText('');
  }

  final AssetCache assetCache = Get.find<AssetCache>();

  String? imageUrl;
  String? wordsImageUrl;
  String? riveImageUrl;
  String? riveBankUrl;
  var currentText = ''.obs;

  late TextEditingController textEditingController;
  late Q30Instance qInst;

<<<<<<< HEAD
=======


>>>>>>> review
  @override
  void onClose() {
    super.onClose();

    currentText.close();
  }

  onTyped() {
    _updateCurrentText(textEditingController.text);
  }

  void _updateCurrentText(String text) {
    final ommitedWord = qInst.ommitedWords[0];
    final String input = text.isEmpty ? '_' : text;

    if (qInst.solution.contains(' $ommitedWord ')) {
      currentText.value =
          qInst.solution.replaceFirst(' $ommitedWord ', ' $input ');
    } else if (qInst.solution.contains(' $ommitedWord')) {
      currentText.value =
          qInst.solution.replaceFirst(' $ommitedWord', ' $input');
    } else if (qInst.solution.contains('$ommitedWord ')) {
      currentText.value =
          qInst.solution.replaceFirst('$ommitedWord ', '$input ');
    } else {
      currentText.value = qInst.solution.replaceFirst(ommitedWord, input);
    }
  }
}
