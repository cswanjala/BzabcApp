import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_51.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuestionController<Q extends QuestionInstance> extends BaseController {
  QuestionController({
    required this.template,
  });

  // Assign this externally and repeatedly from the QuizController
  Q? _questionInstance;
  Q? get questionInstance => _questionInstance;
  final CourseTemplate template;

  SystemSounds? _systemSounds = Get.find<SystemSounds>();
  AssetCache? _assetCache = Get.find<AssetCache>();
  late QuizController quizController = Get.find<QuizController>();

  @override
  bool get fetchUser => false;

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    _systemSounds = null;
    _assetCache = null;
    super.onClose();
  }

  final pagingController = PagingController();

  var allStudents = [].obs;

  // Don't destroy the controller. Merely assign new question instance.
  void onBody() {}

  void setQuestionInstance(Q questionInstance) {
    _questionInstance = questionInstance;
    if (quizController.playedQuestionId != questionInstance.questionId) {
      playQuestion();
    }
  }

  void playQuestion() {
    quizController.playedQuestionId = this.questionInstance?.questionId;
    if (questionInstance != null &&
        _systemSounds != null &&
        _assetCache != null &&
        (questionInstance as QBaseInstance).sound != "") {
      //quizController.playedQuestionId = this.questionInstance?.questionId;
      _systemSounds!.playFileOnce(_assetCache!.findSound(
          template.urlForSound((questionInstance as QBaseInstance).sound)));
      Future.delayed(Duration.zero, () async {
        quizController.hasQSound.value = true;
      });
    } else {
      debugPrint("test");
      Future.delayed(Duration.zero, () async {
        quizController.hasQSound.value = false;
      });
    }
  }

  reOrder(oldIndex, newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    if (questionInstance != null) {
      final item = (questionInstance as Q51Instance).text.removeAt(oldIndex);
      (questionInstance as Q51Instance).text.insert(newIndex, item);
      update();
    }
  }
}
