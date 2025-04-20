import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/modules/qr_code_generator/controllers/qr_code_generator_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screen_layout/screen_layout.dart';

class QrCodeGeneratorScreen extends BaseView<QrCodeGeneratorController> {
  QrCodeGeneratorScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: FloatingActionButton(
            key: const Key("close"),
            onPressed: () {
              Get.back();
            },
            child: const Icon(
              Icons.close,
            ),
          ),
        ),
        SizedBox(
          width: 100.w,
          child: Obx(() => controller.qrString.value == ''
              ? Container()
              : Center(
                  child: Container(
                    height: 350,
                    width: 350,
                    color: Colors.white,
                    child: QrImageView(
                      data: controller.qrString.value,
                      version: QrVersions.auto,
                      size: 350.0,
                    ),
                  ),
                )),
        ),
      ],
    );
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
