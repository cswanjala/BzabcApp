import 'dart:io';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';

/// avatar.dart
///
/// User avatar display element
///

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserAvatar extends StatelessWidget {
  final String userName;
  final String? avatarUrl;

  const UserAvatar({super.key,
    required this.userName,
    this.avatarUrl,
  });

  // build()
  @override
  Widget build(BuildContext context) {
    AssetCache assetCache = Get.find();
    File? imageFile;

    if (avatarUrl != null && avatarUrl != '') {
      try {
        imageFile = File(assetCache.findImage(avatarUrl!));
      } on Exception {
<<<<<<< HEAD
        
=======
        /// : error messages?
>>>>>>> review
        /// When the asset cache can't find the asset, we consider it
        /// a serious and rare error that is to be reported instead of recovered.
      }
    }

    return SizedBox(
      width: 104,
      height: 104,
      child: Center(
        child: Stack(
          children: [
            Center(
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 48,
                child: CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 40,
                  backgroundImage:
                      imageFile != null ? Image.file(imageFile).image : null,
                ),
              ),
            ),
            Positioned(
              bottom: 12.0,
              left: 2.0,
              right: 2.0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.all(Radius.circular(6)),
                ),
                child: Center(
                    child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  } // end build()

}
