import 'package:flutter/widgets.dart';

class NavigationModel {
  final int index;
  final String icon;
  final Widget widget;

  NavigationModel(
      {required this.index, required this.icon, required this.widget});

  // NavigationScreen(
  //     {required this.index, required this.icon, required this.widget});
}
