/// lessonbutton.dart
///
library;

// ignore_for_file: empty_catches

import 'dart:io';

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LessonButton extends StatelessWidget {
  final String lessonName;
  final String imageUrl;
  final dynamic onTap;

  const LessonButton({super.key,
    this.lessonName = AppStrings.lesson,
    this.imageUrl = "",
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    AssetCache assetCache = Get.find();
    dynamic decor;

    if (imageUrl.isNotEmpty) {
      try {
        var imagePath = assetCache.findImage(imageUrl);
        File file = File(imagePath);
        decor = DecorationImage(
          fit: BoxFit.cover,
          image: FileImage(file),
        );
<<<<<<< HEAD
      } on Exception catch (e) {
        if (kDebugMode) {
          print(e);
        }
=======
      } on Exception {
>>>>>>> review
      }
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 96,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: const BorderRadius.all(Radius.circular(6.0)),
          image: decor,
        ),
        child: Text(lessonName),
      ),
    );
  }
}
