import 'dart:io';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class BzImage extends StatefulWidget {
  final String uri;
  final bool isSvg;

  const BzImage({super.key, required this.uri, this.isSvg = false});

  @override
  State<BzImage> createState() => _BzImageState();
}

class _BzImageState extends State<BzImage> {
  bool isLoading = true;
  late String imagePath;
  late File? imageFile;
  String? svgString;

  @override
  void initState() {
    super.initState();
    getImage();
  }

  getImage() async {
    AssetCache assetCache = Get.find<AssetCache>();
    try {
      imagePath = assetCache.findImage(widget.uri);

      imageFile = File(imagePath);
      svgString = imageFile?.readAsStringSync();
      setState(() {
        isLoading = false;
      });
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    if (isLoading == true) {
      imagePath = await assetCache.fetchImage(widget.uri);

      imageFile = File(imagePath);
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: isLoading == true
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : (widget.isSvg
              ? SvgPicture.string(svgString!)
              : Image.file(imageFile!)),
    );
  }
}
