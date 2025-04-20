import 'package:bzabcflutter/app/core/widget/widgets/quickstart_steps_widget.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/widget/border_container.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

import 'get_started_button_widget.dart';

class GetStartedLayout extends AppWidgetState {
  const GetStartedLayout({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
<<<<<<< HEAD
    if (kDebugMode) {
      print(deviceUtils.screenSize);
    }
=======
>>>>>>> review

    return Padding(
      padding: isMobile
          ? const EdgeInsets.only(top: 8.0, left: 10, right: 10)
          : const EdgeInsets.only(
              top: 20,
              bottom: 20,
              left: 40.0,
              right: 40.0,
            ),
      child: BorderContainer(
        borderWidth: ScreenHelpers.isMobile ? null : 6,
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: isMobile
                  ? Container(
                      padding: const EdgeInsets.all(5),
                      margin: EdgeInsets.only(
                        left: MediaQuery.of(context).padding.right > 0.0
                            ? 0.2.w
                            : 0.9.w,
                        right: MediaQuery.of(context).padding.right > 0.0
                            ? 0.2.w
                            : 0.9.w,
                      ),
                      height: MediaQuery.of(context).padding.right > 0.0
                          ? 21.w
                          : 24.w,
                      alignment: Alignment.center,
                      child: Image.asset(Images.quickStartImage),
                    )
                  : Container(
                      padding: const EdgeInsets.all(5),
                      child: Image.asset(Images.quickStartImage),
                    ),
            ),
            const Expanded(
              flex: 1,
              child: QuickStartStepsWidget(
                isActiveIndex: 0,
                isVerticalList: true,
              ),
            ),
            const Expanded(flex: 1, child: GetStartedButtonWidget()),
          ],
        ),
      ),
    );
  }
}
