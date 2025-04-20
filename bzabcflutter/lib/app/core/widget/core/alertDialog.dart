// ignore: file_names
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:screen_layout/screen_layout.dart';

import '/app/core/values/app_colors.dart';
import '/app/core/values/app_strings.dart';
import '/app/core/values/theme_helper.dart';
import '/app/core/values/theme_styles.dart';
import '/app/core/values/theme_text.dart';

/// Shows an alert dialog based on platform (iOS or Android).
void showAlertBox(
    BuildContext context, {
      String? title,
      String? contentText,
      Widget? content,
      String? cancelText,
      String? submitText,
      void Function()? onCancelClicked,
      void Function()? onSubmitClicked,
      TextStyle? cancelTextStyle,
      TextStyle? submitTextStyle,
      bool isDismissable = true,
      bool centerAlign = true,
      bool isBoldSubmit = false,
    }) {
  final actions = <Widget>[];

  if (cancelText != null) {
    actions.add(Platform.isIOS
        ? CupertinoDialogAction(
      onPressed: onCancelClicked,
      child: Text(
        cancelText,
        style: cancelTextStyle ??
            ThemeStyle.subheadingStyle.copyWith(
              color: AppColors.colorPrimarySwatch,
            ),
      ),
    )
        : TextButton(
      onPressed: onCancelClicked,
      child: Text(
        cancelText,
        textAlign: TextAlign.center,
        style: cancelTextStyle ??
            ThemeStyle.subheadingStyle.copyWith(
              color: AppColors.black,
              fontSize: ScreenHelpers.isMobile ? 15 : 20,
            ),
      ),
    ));
  }

  if (submitText != null) {
    actions.add(Platform.isIOS
        ? CupertinoDialogAction(
      onPressed: onSubmitClicked,
      child: Text(
        submitText,
        style: submitTextStyle ??
            ThemeStyle.subheadingStyle.copyWith(
              color: AppColors.colorPrimarySwatch,
              fontWeight: isBoldSubmit ? FontWeight.w600 : FontWeight.w400,
            ),
      ),
    )
        : TextButton(
      onPressed: onSubmitClicked,
      child: Text(
        submitText,
        textAlign: TextAlign.center,
        style: submitTextStyle ??
            ThemeStyle.subheadingStyle.copyWith(
              color: AppColors.black,
              fontSize: ScreenHelpers.isMobile ? 15 : 20,
            ),
      ),
    ));
  }

  showGeneralDialog(
    context: context,
    barrierDismissible: isDismissable,
    barrierLabel:
    MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black45,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (
        BuildContext buildContext,
        Animation animation,
        Animation secondaryAnimation,
        ) =>
    Platform.isIOS
        ? CupertinoAlertDialog(
      title: title != null
          ? Text(
        title,
        textAlign: TextAlign.center,
        style: ThemeStyle.subheadingStyle
            .copyWith(color: Colors.black),
      )
          : Container(),
      content: contentText != null
          ? Padding(
        padding: const EdgeInsets.only(top: 2.0),
        child: Text(
          contentText,
          textAlign: TextAlign.center,
          style: ThemeStyle.subheadingStyle
              .copyWith(fontSize: 15),
        ),
      )
          : content,
      actions: actions,
    )
        : AlertDialog(
      buttonPadding: const EdgeInsets.all(0.0),
      contentPadding: const EdgeInsets.all(0.0),
      shape: const ContinuousRectangleBorder(),
      title: title != null
          ? Text(
        title,
        textAlign: centerAlign
            ? TextAlign.center
            : TextAlign.left,
        style: ThemeStyle.subheadingStyle.copyWith(
          color: AppColors.black,
          fontSize: ScreenHelpers.isMobile ? 18 : 24,
        ),
      )
          : Container(),
      content: contentText != null
          ? Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: Text(
          contentText,
          textAlign: centerAlign
              ? TextAlign.center
              : TextAlign.left,
          style: ThemeStyle.subheadingStyle.copyWith(
            color: AppColors.black,
            fontSize: ScreenHelpers.isMobile ? 15 : 18,
          ),
        ),
      )
          : content,
      actions: actions,
    ),
  );
}

/// CustomAlertDialog class encapsulating reusable dialogs.
class CustomAlertDialog {
  /// Shows an age picker dialog.
  static Future<void> showAgePicker(
      BuildContext context, {
        void Function()? onCancelClicked,
        required void Function(int) onSubmitClicked,
      }) async {
    showAlertBox(
      context,
      title: "Choose Age",
      content: Container(
        width: 300,
        height: 200,
        alignment: Alignment.center,
        child: Scrollbar(
          child: ListView.builder(
            itemBuilder: (context, index) {
              return Material(
                child: ListTile(
                  onTap: () => onSubmitClicked(index + 1),
                  title: ThemeText.subheading(
                    '${index + 1}',
                    align: TextAlign.center,
                  ),
                ),
              );
            },
            itemCount: 15,
          ),
        ),
      ),
      cancelText: "Cancel",
      onCancelClicked: onCancelClicked,
    );
  }

  /// Shows a picture selection dialog.
  static Future<void> showPictureDialog(
      BuildContext context, {
        required void Function(ImageSource) onSubmitClicked,
      }) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.all(10),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  ThemeText.body(
                    AppStrings.pictureTime.tr,
                    fontSize: ScreenHelpers.isMobile ? 18.0 : 24,
                  ),
                  ThemeHelper.verticalSpaceRegular,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildUploadButton(
                        ImageSource.gallery,
                        Icons.photo,
                        "GALLERY",
                        onTap: () => onSubmitClicked(ImageSource.gallery),
                      ),
                      ThemeHelper.horizontalSpaceRegular,
                      _buildUploadButton(
                        ImageSource.camera,
                        Icons.photo_camera,
                        "CAMERA",
                        onTap: () => onSubmitClicked(ImageSource.camera),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppStrings.cancel.tr),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  /// Builds a themed upload button for the picture dialog.
  static Widget _buildUploadButton(
      ImageSource source,
      IconData icon,
      String buttonTitle, {
        void Function()? onTap,
      }) {
    return InkWell(
      onTap: onTap,
      child: Opacity(
        opacity: 0.8,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
          height: 50.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: AppColors.colorPrimaryGreen,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                alignment: Alignment.center,
                child: ThemeText.subheading(
                  buttonTitle,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                ),
              ),
              ThemeHelper.horizontalSpaceRegular,
              Icon(
                icon,
                size: ScreenHelpers.isMobile ? 26 : 32,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
