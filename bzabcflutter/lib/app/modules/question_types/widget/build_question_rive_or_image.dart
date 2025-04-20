import 'dart:io';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:path/path.dart' as path;

import '../../../data/model/template/templatedata.dart';

class BuildQuestionRiveOrImage extends StatelessWidget {
  final CourseTemplate template;
  const BuildQuestionRiveOrImage({
    super.key,
    required this.template,
    this.resourceUrl,
    this.riveBoard = 'Full_Height',
  });

  final String? resourceUrl;
  final String? riveBoard;

  @override
  Widget build(BuildContext context) {
    if (resourceUrl != null &&
        resourceUrl!.isNotEmpty &&
        resourceUrl?.substring(resourceUrl!.length - 1) != "/") {
      String ext = path.extension(resourceUrl!).toLowerCase();

      // If riveUrl is provided, return the BuildQuestionRive widget
      if (ext == '.riv' || ext == '.rive') {
        return BuildQuestionRive(
          riveUrl: template.urlForRive(resourceUrl!),
          riveBoard: riveBoard,
        );
      }

      // If imageUrl is provided, return the BuildQuestionImage widget
      else if (ext == '.png' ||
          ext == '.jpg' ||
          ext == '.jpeg' ||
          ext == '.gif') {
        return BuildQuestionImage(
          imageUrl: template.urlForImage(resourceUrl!),
        );
      }
    }

    // If neither riveUrl nor imageUrl is provided, return an empty Container
    return Container();
  }
}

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

// This class is a StatelessWidget that tries to build a Rive animation from a provided URL
class BuildQuestionRive extends StatelessWidget {
  // The constructor takes an optional riveUrl parameter that denotes the URL of the Rive file
  const BuildQuestionRive(
<<<<<<< HEAD
      {Key? key, this.riveUrl, this.riveBoard = "Full_Height"})
      : super(key: key);
=======
      {super.key, this.riveUrl, this.riveBoard = "Full_Height"});
>>>>>>> review
  final String? riveUrl;
  final String? riveBoard;

  final fullHeightAspect = 1024 / 1648;
  final multipleChoiceAspect = 1320 / 780;
  final multipleChoiceSmallAspect = 800 / 780;
  final lineDragAspect = 600 / 360;

  @override
  Widget build(BuildContext context) {
    // Get the instance of AssetCache
    AssetCache assetCache = Get.find<AssetCache>();
    // ignore: prefer_typing_uninitialized_variables
    var ratio;
    switch (riveBoard) {
      case "Full_Height":
        ratio = fullHeightAspect;
        break;
      case "Multiple_Choice":
        ratio = multipleChoiceAspect;
        break;
      case "MC_Small":
        ratio = multipleChoiceSmallAspect;
        break;
      case "Line_Drag":
        ratio = lineDragAspect;
        break;
    }

    // If riveUrl is not null and it is not empty
    if (riveUrl != null && riveUrl!.isNotEmpty) {
      try {
        // Try to find the rive file in the cache
        assetCache.findRive(riveUrl!);
        // If found, return the RiveAnimation
        return AspectRatio(
          aspectRatio: ratio,
          // child: RiveAnimation.asset(
          //   rivePath,
          //   artboard: riveBoard,
          // ),
          child: RiveAnimation.network('$riveUrl'),
        );
      } on AssetNotFoundException {
        // If not found, print an error and try to download it
        // Returns the FutureBuilder that handles the downloading process
        return _downloadAndDisplayRive(context, ratio);
      }
    }

    // If the riveUrl is null or empty, return an empty Container
    return Container();
  }

  // This function returns a FutureBuilder that handles the downloading of the Rive file
  FutureBuilder<void> _downloadAndDisplayRive(
      BuildContext context, double ratio) {
    return FutureBuilder<String>(
      // Call the _downloadRive function to start the download
      future: _downloadRive(),
      // Build UI based on the connection state and data of the Future
      builder: (context, snapshot) {
        // If the download is in progress, display a CircularProgressIndicator
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasError) {
          // If there's an error, print it and display an error Icon
          return const Icon(Icons.error);
        } else if (snapshot.hasData) {
          // If the download is successful, build the RiveAnimation
          return AspectRatio(
            aspectRatio: ratio,
            child: RiveAnimation.asset(
              snapshot.data!,
              artboard: riveBoard,
            ),
          );
        } else {
          // If there's no data, return an empty Container
          return Container();
        }
      },
    );
  }

  // This function handles the actual download process
  Future<String> _downloadRive() async {
    // Get the instance of AssetCache
    AssetCache assetCache = Get.find<AssetCache>();
    try {
      // Try to fetch the Rive file from the URL
      var rivePath = await assetCache.fetchRive(riveUrl!);
      // If successful, return the path of the downloaded Rive file
      return rivePath;
    } catch (e) {
      // If there's an error, print it and return an empty string
      return '';
    }
  }
}
