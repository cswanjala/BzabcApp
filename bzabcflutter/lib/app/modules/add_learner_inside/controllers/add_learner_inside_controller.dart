import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:image_picker/image_picker.dart';

class AddLearnerInsideController extends BaseController {
  final GlobalKey<FormState> registerChildFormKey = GlobalKey<FormState>();

  late TextEditingController nameController, ageController;

  late FocusNode nameFocusNode, ageFocusNode;

  var email = '';
  var password = '';

  File? pickedFile;
  ImagePicker imagePicker = ImagePicker();

  var isProficPicPathSet = false.obs;
  var profilePicPath = "".obs;

<<<<<<< HEAD
  // ignore: unused_field
  List<XFile>? _imageFileList;

  // ignore: unused_element
  set _imageFile(XFile? value) {
    _imageFileList = value == null ? null : [value];
  }
=======

>>>>>>> review

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    ageController = TextEditingController();
    nameFocusNode = FocusNode();
    ageFocusNode = FocusNode();
  }


  @override
  void onClose() {
    isProficPicPathSet.close();
    profilePicPath.close();

    super.onClose();
  }

  @override
  dispose() {
    nameController.dispose();
    ageController.dispose();
    nameFocusNode.dispose();
    ageFocusNode.dispose();
    super.dispose();
  }

  Future<void> takePhoto(ImageSource source) async {
    final pickedImage =
        await imagePicker.pickImage(source: source, imageQuality: 100);

    pickedFile = File(pickedImage!.path);

    setProfileImagePath(pickedFile!.path);

    // Get.back();

    // print(pickedFile);
  }

  showPicker(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return CupertinoPicker(
            backgroundColor: Colors.white,
            onSelectedItemChanged: (value) {
              ageController.text = (value + 1).toString();
            },
            selectionOverlay: const CupertinoPickerDefaultSelectionOverlay(
              capEndEdge: false,
              capStartEdge: true,
            ),
            useMagnifier: true,
            itemExtent: 32.0,
            children: [
              ThemeText.headingFour('1'),
              ThemeText.headingFour('2'),
              ThemeText.headingFour('3'),
              ThemeText.headingFour('4'),
              ThemeText.headingFour('5'),
              ThemeText.headingFour('6'),
              ThemeText.headingFour('7'),
              ThemeText.headingFour('8'),
              ThemeText.headingFour('9'),
              ThemeText.headingFour('10'),
              ThemeText.headingFour('11'),
              ThemeText.headingFour('12'),
              ThemeText.headingFour('13'),
              ThemeText.headingFour('14'),
            ],
          );
        });
  }

  void setProfileImagePath(String path) {
    profilePicPath.value = path;
    isProficPicPathSet.value = true;
  }
  
  @override
  void onHidden() {
  }
}
