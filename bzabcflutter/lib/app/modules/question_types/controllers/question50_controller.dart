import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/model/q50_model.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_50.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rect_getter/rect_getter.dart';

class Question50Controller extends BaseController {
  Question50Controller({
    required this.template,
    required this.questionInstance,
  }) : super() {
    starsCount.value = questionInstance.points;
  }

  final Q50Instance questionInstance;
  final CourseTemplate template;

  @override
  bool get fetchUser => false;

  final pagingController = PagingController();
  var starsCount = 0.obs;

  final AssetCache assetCache = Get.find<AssetCache>();

  bool dragging = false;
  RxList<QT50LineModel> lineModels = RxList<QT50LineModel>();
  var tempLine = Rx<QT50LineModel?>(null);
  var imgKeys = {};
  var labelKeys = {};
  var globalKey = RectGetter.createGlobalKey();
  SystemSounds? _systemSounds = Get.find<SystemSounds>();
  AssetCache? _assetCache = Get.find<AssetCache>();

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    super.onClose();
    _systemSounds = null;
    _assetCache = null;
  }

  void checkStartDownDragging(DragDownDetails details) {
    if (dragging) {
      return;
    }

    Offset offset = details.globalPosition;
    String img = '';
    Rect? r;
    for (var e in imgKeys.keys) {
      var key = imgKeys[e];
      Rect rect = RectGetter.getRectFromKey(key)!;
      if (rect.contains(offset)) {
        img = e;
        r = rect;
      }
    }

    final hasLine =
        lineModels.where((element) => element.image == img).isNotEmpty;

    if (hasLine == false && r != null && img != '') {
      Rect gRect = RectGetter.getRectFromKey(globalKey)!;

      dragging = true;
      tempLine.value = QT50LineModel();
      tempLine.value!.start = Offset(
          r.left + r.width / 2 - gRect.left, r.top + r.height - gRect.top);
      tempLine.value!.end = details.localPosition;
      tempLine.value!.image = img;
      tempLine.value!.global = details.globalPosition;
    } else {
      dragging = false;
      tempLine.value = null;
    }
  }

  void checkCancelDragging() {
    dragging = false;
    tempLine.value = null;
  }

  void checkUpdateDragging(DragUpdateDetails details) {
    if (dragging) {
      tempLine.value = tempLine.value!.copyWith(
        end: details.localPosition,
        global: details.globalPosition,
      );
    }
  }

  void checkEndDragging(DragEndDetails details) {
    if (!dragging) {
      return;
    }

    Offset offset = tempLine.value!.global;
    String lbl = '';
    Rect? r;
    for (var e in labelKeys.keys) {
      var key = labelKeys[e];
      Rect rect = RectGetter.getRectFromKey(key)!;
      if (rect.contains(offset)) {
        lbl = e;
        r = rect;
      }
    }
    if (r != null) {
      Rect gRect = RectGetter.getRectFromKey(globalKey)!;
      tempLine.value!.end =
          Offset(r.left + r.width / 2 - gRect.left, r.top - gRect.top);
      tempLine.value!.label = lbl;
      _checkAnswer(tempLine.value!);
      dragging = false;
      tempLine.value = null;
      _checkIfDone();
    } else {
      dragging = false;
      tempLine.value = null;
    }
  }

  void checkStartDragging(DragStartDetails details) {
    if (tempLine.value != null) {
      tempLine.value = tempLine.value!.copyWith(
        end: details.localPosition,
        global: details.globalPosition,
      );
    }
  }

  void _checkAnswer(QT50LineModel line) {
    final used =
        lineModels.where((element) => element.label == line.label).isNotEmpty;
    if (used) {
      return;
    }

    final solutions = questionInstance.solutions.where((element) =>
        (element.image == line.image && element.label == line.label));

    if (solutions.isNotEmpty) {
      lineModels.add(tempLine.value!);
      _systemSounds!.playFileOnce(
          _assetCache!.findSound(template.urlForSound(solutions.first.sound)));
    } else {
      _systemSounds?.playNegative();
      starsCount -= 1;
      if (starsCount == 0) {
        _submit();
      }
    }
  }

  void _checkIfDone() {
    if (lineModels.length == questionInstance.images.length) {
      _submit();
    }
  }

  void _submit() {
    final String result =
        starsCount == 0 ? '' : '${questionInstance.points - starsCount.value}';
    Get.find<QuizController>().submitAnswer(result);
  }
}
