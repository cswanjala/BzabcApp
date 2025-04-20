import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';
import '/app/core/values/theme_text.dart';

class InfoContainer extends StatelessWidget {
  const InfoContainer({
    super.key,
    required this.title,
    this.subTitle,
    required this.description,
  });

  final String title;
  final String? subTitle;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.headerBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.headerBg,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Column(
              children: [
                ThemeText.body(
                  title,
                  fontSize: 1.9.w,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  maxLines: 2,
                  align: TextAlign.center,
                ),
                if (subTitle != null) ...[
                  ThemeText.body(
                    subTitle!,
                    fontSize: 1.5.w,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    maxLines: 2,
                    align: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                ],
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              padding: const EdgeInsets.all(15),
              child: ThemeText.body(
                description,
                fontSize: 1.7.w,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
