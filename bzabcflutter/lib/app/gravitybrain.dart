import 'dart:ui';

import 'package:bzabcflutter/app/bindings/initial_binding.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:screen_layout/screen_layout.dart';

import 'core/values/config.dart';
import 'package:bzabcflutter/lang/translation.dart';
import 'routes/app_pages.dart';

class GravityBrain extends StatelessWidget {
  const GravityBrain({super.key});

  @override
  Widget build(BuildContext context) {
    _setup(context);

    return ResponsiveLayout(
      builder: (context, orientation, screenType) {
        SystemChrome.setPreferredOrientations([
          if (ScreenHelpers.isTablet)
            DeviceOrientation.landscapeRight,
          DeviceOrientation.landscapeLeft,
<<<<<<< HEAD
        ];
      } else {
        orientations = [DeviceOrientation.landscapeRight];
      }
      SystemChrome.setPreferredOrientations(orientations);
      return GetMaterialApp(
        title: 'BZAbc', // Application title
        initialBinding: InitialBinding(),
        theme: Themes.getTheme(), // Application theme/styless
        translations: BzTranslation(), // your translations
        locale: PlatformDispatcher
            .instance.locale, // translations will be displayed in that locale
        fallbackLocale: const Locale('en', 'US'),
        initialRoute: Routes.initial, // Application start page
        getPages: AppPages.routes,
=======
        ]);
>>>>>>> review

        return GetMaterialApp(
          title: 'BZAbc',
          initialBinding: InitialBinding(),
          theme: Themes.getTheme(),
          translations: BzTranslation(),
          locale: PlatformDispatcher.instance.locale,
          fallbackLocale: const Locale('en', 'US'),
          initialRoute: Routes.Initial,
          getPages: AppPages.routes,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }

  Future<void> _getStoragePermission() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
      if (!status.isGranted) {
        throw Exception('Storage permission not granted');
      }
    }
  }

  void _setup(BuildContext context) {
<<<<<<< HEAD
    // Make sure we have local storage permission.
    // 
    _getStoragePermission();
=======
    // Ensure we have local storage permission.
    _getStoragePermission().catchError((error) {
      // Handle permission error gracefully, e.g., show a dialog or message.
      if (kDebugMode) {
        print('Permission error: $error');
      }
    });
>>>>>>> review
  }
}
