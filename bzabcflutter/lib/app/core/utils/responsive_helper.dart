import 'package:get/get.dart';

class ResponsiveHelper {
  static double get deviceWidth => Get.width;

  static double get deviceHeight => Get.height;

  static double getScaledWidth(double percent) {
    return percent * deviceWidth / 100;
  }

  static double getScaledHeight(double percent) {
    return percent * deviceHeight / 100;
  }
}

double get getHeight => Get.height;
double get getWidth => Get.width;
