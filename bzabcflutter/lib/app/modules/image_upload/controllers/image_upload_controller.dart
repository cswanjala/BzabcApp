import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class ImageUploadController extends BaseController {
  File? pickedFile;
  ImagePicker imagePicker = ImagePicker();

  bool isProfilePicPathSet = false;
  String profilePicPath = "";

  AnimationState state = AnimationState.show;

  Future<void> takePhoto(ImageSource source) async {
    final pickedImage =
        await imagePicker.pickImage(source: source, imageQuality: 100);

    if (pickedImage != null) {
      pickedFile = File(pickedImage.path);

      if (pickedFile != null) {
        ImageCropper cropper = ImageCropper();
        CroppedFile? croppedFile = await cropper.cropImage(
          sourcePath: pickedFile!.path,
          maxWidth: 250,
          maxHeight: 250,
          aspectRatio: const CropAspectRatio(
            ratioX: 1.0,
            ratioY: 1.0,
          ),
          compressQuality: 100,
          cropStyle: CropStyle.rectangle,
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
          ],
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: 'Crop Picture',
              toolbarColor: AppColors.colorPrimaryGreen,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.square,
              lockAspectRatio: true,
              showCropGrid: true,
              hideBottomControls: true,
            ),
            IOSUiSettings(
              resetAspectRatioEnabled: true,
              hidesNavigationBar: false,
              aspectRatioLockEnabled: true,
              aspectRatioLockDimensionSwapEnabled: true,
              cancelButtonTitle: "Cancel",
              rotateButtonsHidden: true,
              resetButtonHidden: true,
              aspectRatioPickerButtonHidden: true,
              doneButtonTitle: "Done",
              rotateClockwiseButtonHidden: true,
            ),
          ],
        );

        if (croppedFile != null) {
          setProfileImagePath(croppedFile);
        }
      }
    }
  }

   @override
  void onHidden() {
  }

  Future<void> setProfileImagePath(CroppedFile file) async {
    profilePicPath = file.path;
    // var profilePicPath2 = new File(file.path);
    // var decoded = await decodeImageFromList(profilePicPath2.readAsBytesSync());
    // print('IMAGE HEIGHT::::::${decoded.height}');
    // print('IMAGE WIDTH::::::${decoded.width}');
    isProfilePicPathSet = true;
    update();
  }
}

enum AnimationState {
  show,
  hide,
}
