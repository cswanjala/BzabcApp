// ignore_for_file: use_build_context_synchronously

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/controllers/qr_code_scanner_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:screen_layout/screen_layout.dart';
import 'm_scanner.dart';

class QRCodeScannerView extends BaseView<QrCodeScannerController> {
  QRCodeScannerView({super.key});

  @override
  Widget body(BuildContext context) {
    double horizontalPadding = ScreenHelpers.isMobile ? 20 : 60;

    double leftSideBarWidth = isMobile
        ? 90 + ThemeHelper.regularSpace
        : 105 + ThemeHelper.mediumSpace;

    double mainAxisExtent =
        ((100.w - leftSideBarWidth - (horizontalPadding * 2)));

    return Builder(
      builder: (context) {
        return Container(
          color: Colors.white,
          child: Stack(
            children: [
              Center(
                child: MScanner(
                    controller: controller.controller,
                    fit: BoxFit.contain,
                    allowDuplicates: true,
                    onDetect: (barcode, args) {
                      controller.barcode.value = barcode.rawValue ?? "";

                      if (barcode.rawValue != null && barcode.rawValue != "") {
                        controller.qrCheck(barcode.rawValue!);
                      }
                    }),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  alignment: Alignment.bottomCenter,
                  height: 100,
                  width: mainAxisExtent,
                  color: Colors.black.withOpacity(0.4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        color: Colors.white,
                        icon: ValueListenableBuilder(
                          valueListenable: controller.controller.torchState,
                          builder: (context, state, child) {
                            switch (state) {
                              case TorchState.off:
                                return const Icon(Icons.flash_off,
                                    color: Colors.grey);
                              case TorchState.on:
                                return const Icon(Icons.flash_on,
                                    color: Colors.yellow);
                            }
                          },
                        ),
                        iconSize: 32.0,
                        onPressed: () => controller.controller.toggleTorch(),
                      ),
                      IconButton(
                          color: Colors.white,
                          icon: controller.isStarted.value
                              ? const Icon(Icons.stop)
                              : const Icon(Icons.play_arrow),
                          iconSize: 32.0,
                          onPressed: () {
                            controller.isStarted.value
                                ? controller.controller.stop()
                                : controller.controller.start();
                            controller.isStarted.value =
                                !controller.isStarted.value;
                          }),
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: FittedBox(
                            child: Text(
                              controller.barcode.value,
                              overflow: TextOverflow.fade,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium!
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        color: Colors.white,
                        icon: ValueListenableBuilder(
                          valueListenable:
                              controller.controller.cameraFacingState,
                          builder: (context, state, child) {
                            switch (state) {
                              case CameraFacing.front:
                                return const Icon(Icons.camera_front);
                              case CameraFacing.back:
                                return const Icon(Icons.camera_rear);
                            }
                          },
                        ),
                        iconSize: 32.0,
                        onPressed: () => controller.controller.switchCamera(),
                      ),
                      IconButton(
                        color: Colors.white,
                        icon: const Icon(Icons.image),
                        iconSize: 32.0,
                        onPressed: () async {
                          final ImagePicker _picker = ImagePicker();
                          // Pick an image
                          final XFile? image = await _picker.pickImage(
                              source: ImageSource.gallery);
                          if (image != null) {
                            if (await controller.controller
                                .analyzeImage(image.path)) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(
                                content: Text('Barcode found!'),
                                backgroundColor: Colors.green,
                              ));
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(
                                content: Text('No barcode found!'),
                                backgroundColor: Colors.red,
                              ));
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  dynamic appBarText() {
    return AppStrings.magicLogin.tr;
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  Color pageBackgroundColor() {
<<<<<<< HEAD
    //  implement pageBackgroundColor
=======
    // : implement pageBackgroundColor
>>>>>>> review
    return AppColors.pageBackground;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
