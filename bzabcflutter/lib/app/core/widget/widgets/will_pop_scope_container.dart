// ignore_for_file: deprecated_member_use

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class WillPopScopeContainer extends AppWidgetState {
  final Widget child;
  const WillPopScopeContainer({super.key, required this.child});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return WillPopScope(
      onWillPop: () async {
        bool willLeave = false;
        // show the confirm dialog
        await showDialog(
            context: context,
            builder: (_) => AlertDialog(
                  title: Text(AppStrings.exitAppMsg.tr),
                  actions: [
                    ElevatedButton(
                        onPressed: () {
                          willLeave = true;
                          Navigator.of(context).pop(true);
                        },
                        child: Text(AppStrings.yes.tr)),
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(AppStrings.no.tr))
                  ],
                ));
        return willLeave;
      },
      child: child,
    );
  }
}
