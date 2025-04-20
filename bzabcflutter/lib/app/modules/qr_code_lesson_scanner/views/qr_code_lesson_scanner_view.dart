import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/modules/qr_code_lesson_scanner/controllers/qr_code_lesson_scanner_controller.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/views/m_scanner.dart';
import 'package:flutter/material.dart';

class QRCodeLessonScannerView extends BaseView<QrCodeLessonScannerController> {
  QRCodeLessonScannerView({super.key});

  @override
  Widget body(BuildContext context) {
    return Builder(
      builder: (context) {
        return Container(
          color: Colors.white,
          child: Center(
            child: MScanner(
                controller: controller.controller,
                fit: BoxFit.contain,
                allowDuplicates: true,
                onDetect: (barcode, args) {
                  if (barcode.rawValue != null && barcode.rawValue != "") {
                    controller.qrCheck(barcode.rawValue!);
                  }
                }),
          ),
        );
      },
    );
  }

  @override
  dynamic appBarText() {
    return '';
  }

  @override
  List<Widget>? appBarActions(BuildContext context) => [];

  @override
  bool safeArea() {
    return false;
  }

  @override
  Color pageBackgroundColor() {
    return AppColors.pageBackground;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
