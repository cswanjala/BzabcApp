import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:bzabcflutter/app/modules/quiz/model/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StarStatusWidget extends StatelessWidget {
  StarStatusWidget({super.key, this.star = EnumAnswerStatus.none, this.value = 0});

  final EnumAnswerStatus star;
  final int value;

  final QuizController _gamePlayController = Get.find<QuizController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: _buildStar()),
          Flexible(
            flex: 2,
            child: Text(
              '$value',
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStar() {
    switch (star) {
      case EnumAnswerStatus.none:
        return Icon(
          Icons.star_border,
          color: colorsForStatus(star),
        );
      case EnumAnswerStatus.failed:
        return Icon(
          Icons.star,
          color: colorsForStatus(star),
          key: _gamePlayController.blueStarKey,
        );
      case EnumAnswerStatus.success:
        return Icon(
          Icons.star,
          color: colorsForStatus(star),
          key: _gamePlayController.yellowStarKey,
        );
      default:
        return Icon(
          Icons.star_border,
          color: colorsForStatus(star),
        );
    }
  }
}
