import 'package:flutter/material.dart';

class QT50Model {
  final String image;
  final String label;
  String answer;

  QT50Model({required this.image, required this.label, this.answer = ''});
}

class QT50LineModel {
  String? image;
  String? label;
  Offset start;
  Offset end;
  Offset global;

  QT50LineModel({
    this.start = const Offset(0, 0),
    this.end = const Offset(0, 0),
    this.global = const Offset(0, 0),
    this.image,
    this.label,
  });

  QT50LineModel copyWith({
    Offset? start,
    Offset? end,
    required Offset global,
    Offset? image,
    Offset? label,
    // ... other properties if necessary ...
  }) {
    return QT50LineModel(
      start: start ?? this.start,
      end: end ?? this.end,
      global: global,
      image: this.image,
      label: this.label,
      // ... other properties ...
    );
  }
}
