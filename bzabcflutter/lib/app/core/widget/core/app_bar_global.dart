import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';

class GlobalAppBar extends StatelessWidget {
  const GlobalAppBar(
      {super.key,
      required this.barHeight,
      required this.controller,
      required this.title});

  final double barHeight;
  final BaseController controller;
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appBarColor,
      shadowColor: AppColors.appBarColor,
      titleSpacing: 0.0,
      title: Row(
        children: <Widget>[
          Expanded(
            child: Stack(
              fit: StackFit.loose,
              children: <Widget>[
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    height: barHeight,
                    alignment: Alignment.center,
                    child: ThemeText.headingFour(
                      title,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: barHeight,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.only(right: 20),
                        child: IconButton(
                            onPressed: () => controller.logout(context),
                            icon: const Icon(Icons.logout)),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      toolbarHeight: barHeight,
      iconTheme: const IconThemeData(color: Colors.white),
    );
  }
}
