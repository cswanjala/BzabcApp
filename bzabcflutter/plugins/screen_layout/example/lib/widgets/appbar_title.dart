// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

import 'appbar_drawer.dart';

class AppBarTitle extends AppWidgetState {
  const AppBarTitle({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          const AppDrawer(),
          Expanded(
            child: Container(),
          ),
          const Text(
            "STAIRCASE",
            style: TextStyle(fontSize: 24, color: Colors.black),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0.1.w),
      child: const Row(
        children: [
          Text(
            "STAIRCASE",
            style: TextStyle(
                fontSize: 34, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: AppDrawer(),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget buildDesktopPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0.15.w),
      child: const Row(
        children: [
          Text(
            "STAIRCASE",
            style: TextStyle(
                fontSize: 38, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: AppDrawer(),
            ),
          )
        ],
      ),
    );
  }
}
