import 'package:bzabcflutter/app/data/model/answer_status.dart';
import 'package:flutter/material.dart';

class StarStatusWidget extends StatelessWidget {
  const StarStatusWidget({super.key, this.star = AnswerStatus.none, this.value = 0});

  final AnswerStatus star;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Row(
        children: [
          _buildStar(),
          const SizedBox(
            width: 10,
          ),
          Text(
            '$value',
            style: const TextStyle(
              color: Colors.white,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStar() {
    switch (star) {
      case AnswerStatus.none:
        return Icon(
          Icons.star_border,
          color: colorsForStatus(star),
        );
      case AnswerStatus.failed:
        return Icon(
          Icons.star,
          color: colorsForStatus(star),
        );
      case AnswerStatus.success:
        return Icon(
          Icons.star,
          color: colorsForStatus(star),
        );
      default:
        return Icon(
          Icons.star_border,
          color: colorsForStatus(star),
        );
    }
  }
}
