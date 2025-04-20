import 'dart:io';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildQuestionImage extends StatelessWidget {
  const BuildQuestionImage({super.key, this.imageUrl});
  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    AssetCache assetCache = Get.find<AssetCache>();

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      try {
        var imagePath = assetCache.findImage(imageUrl!);
        File file = File(imagePath);
        return Image(
          fit: BoxFit.contain,
          image: FileImage(file),
        );
      } on Exception {
        return Image(
          fit: BoxFit.contain,
          image: NetworkImage(imageUrl!),
        );
      }
    }
    return Container();
  }
}
