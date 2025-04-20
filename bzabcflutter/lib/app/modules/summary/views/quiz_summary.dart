/// quiz_summary.dart
///
/// Post-quiz summary screen
library;

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/modules/summary/controllers/summary_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SummaryScreen extends BaseView<SummaryController> {
  SummaryScreen({super.key});

  @override
  Widget body(BuildContext context) {
<<<<<<< HEAD
    // ignore: unused_local_variable
    SummaryController routeController = Get.find();
=======
    Get.find();
>>>>>>> review

    return Container();
  }
}
