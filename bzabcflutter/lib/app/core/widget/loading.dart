import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:flutter/material.dart';

import '/app/core/values/app_colors.dart';
import '/app/core/widget/elevated_container.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: ElevatedContainer(
        padding: EdgeInsets.all(ThemeHelper.margin),
        child: CircularProgressIndicator(
          color: AppColors.colorPrimaryGreen,
        ),
      ),
    );
  }
}
