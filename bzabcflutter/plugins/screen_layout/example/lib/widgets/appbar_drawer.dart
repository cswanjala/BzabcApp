// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class AppDrawer extends AppWidgetState {
  const AppDrawer({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return IconButton(
      onPressed: () {
        Scaffold.of(context).openDrawer();
      },
      icon: const Icon(
        Icons.menu,
        color: Colors.black,
        size: 28,
      ),
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Messages',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        SizedBox(
          width: 40,
        ),
        Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        SizedBox(
          width: 40,
        ),
        Text(
          'Settings',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
