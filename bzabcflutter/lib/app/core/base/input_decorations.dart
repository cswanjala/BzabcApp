import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

InputDecoration kTextFieldDecoration3(BuildContext context) {
  FontSizer().init(context);
  return InputDecoration(
    labelText: 'Course Title',
    labelStyle: const TextStyle(color: Colors.blue, fontSize: 20),
    border: const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.black,
        width: 0.5,
        strokeAlign: -1.0,
      ),
    ),
    enabledBorder: const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.black,
        width: 0.5,
      ),
    ),
    //contentPadding: EdgeInsets.only(bottom: 10),
    hintText: 'Course title',
    suffixIcon: Container(
      alignment: Alignment.centerRight,

      /// color: Colors.red,
      child: Icon(
        Icons.search,
        size: 4.h,
      ),
    ),
    // hintStyle: fontSizer.arialNarrow11,
    hintStyle: const TextStyle(color: Colors.red, fontSize: 20),
    // fillColor: Colors.red,
  );
}

final kTextFieldDecoration = InputDecoration(
  focusedBorder: const UnderlineInputBorder(
    borderSide: BorderSide(
      color: Colors.black,
      width: 0.5,
    ),
  ),
  border: const UnderlineInputBorder(
    borderSide: BorderSide(
      color: Colors.black,
      width: 0.5,
    ),
  ),
  enabledBorder: const UnderlineInputBorder(
    borderSide: BorderSide(
      color: Colors.black,
      width: 0.5,
    ),
  ),
  //contentPadding: EdgeInsets.only(bottom: 10),
  hintText: 'Course title',
  suffixIcon: Container(
    alignment: Alignment.centerRight,

    /// color: Colors.red,
    child: Icon(
      Icons.search,
      size: 4.h,
    ),
  ),
<<<<<<< HEAD
  hintStyle: FontSizer.arialNarrow11,

  // fillColor: Colors.red,
=======
  hintStyle: fontSizer.arialNarrow11,
>>>>>>> review
);

final kTextFieldDecoration2 = InputDecoration(
  focusedBorder: const UnderlineInputBorder(
      borderSide: BorderSide(
    color: Colors.white,
    width: 0.85,
  )),
  enabledBorder: const UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.white, width: 0.65),
  ),
  hintText: 'Course title',
  suffixIcon: const Icon(
    Icons.search,
    color: Colors.white,
  ),
  hintStyle: subTitleText1Grey,
  border: const UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.white, width: 0.05),
  ),
);
