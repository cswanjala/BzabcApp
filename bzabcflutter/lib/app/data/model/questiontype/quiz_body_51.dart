/*
 "questions": [
    {
    "question_id": "1485",
    "question_type_id": "10",
    "name": "QT10 Sample",
    "description": "This question is a sample of QT10 to be used in the QT sample course.",
    "question_meta": {
    "0": [
    {
    "label": "Select the correct answer",
    "hidden_answer": "Dog",
    "image": "1522190599653.jpeg",
    "sound": "1481216249.mp3"
    }
    ],
    "1": [
    {
    "label": "Select the correct answer",
    "hidden_answer": "Cat",
    "image": "1522190599788.jpeg",
    "sound": "1481216240.mp3"
    }
    ],
    "2": [
    {
    "label": "Select the correct answer",
    "hidden_answer": "Fish",
    "image": "1522190613911.jpeg",
    "sound": "1558237371955.mp3"
    }
    ],
    "3": [
    {
    "label": "Select the correct answer",
    "hidden_answer": "Bird",
    "image": "1522190596496.jpeg",
    "sound": "1481216232.mp3"
    }
    ]
    },
    "iterations": "4",
    "points_each": "1",
    "timer": "45"
    }
    ]
  String urlForMovie(String movName) => "https://$urlbaseMain/movies/$moviePath/$movName";
  String urlForSound(String sndName) => "https://$urlbaseMain/$soundPath/$sndName";
  String urlForImage(String imgName) => "https://bzabc.s3-website-ap-southeast-1.amazonaws.com/images/svgs/$imgName";

 */
import 'dart:io';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/answer_status.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class Question51Body extends StatefulWidget {
  const Question51Body({super.key,
    required this.onCompleted,
    this.questions = const [],
    this.hiddenAnswerIndex = 0,
  });

  final Function onCompleted;
  final int hiddenAnswerIndex;
  final List<dynamic> questions;

  @override
  _Question51Bodytate createState() => _Question51Bodytate();
}

class _Question51Bodytate extends State<Question51Body> {
  String urlForSound(String sndName) =>
      "https://d3q0sn0d4pn16a.cloudfront.net/sounds/$sndName";
  String urlForImage(String imgName) =>
      "https://d3q0sn0d4pn16a.cloudfront.net/images/$imageSizeFolder/$imgName";
  final AssetCache assetCache = Get.find();

  List<DraggableModel> draggingModels = [];

  @override
  void initState() {
    for (var element in widget.questions) {
      draggingModels.add(DraggableModel(
        isAccepted: false,
        isDragging: false,
        image: urlForImage(element['image'] as String),
        answer: element['text_answer'] as String,
      ));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            _buildTitle(),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(16),
                child: _questionBoard(),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: answerView(draggingModels[0]),
                  ),
                  Expanded(
                    child: answerView(draggingModels[1]),
                  ),
                ],
              ),
            )
          ],
        );
      },
    );
  }

  Widget _buildTitle() {
    return Container(
      height: ScreenHelpers.isMobile ? 36 : 50,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(),
          ),
          const Expanded(
            flex: 4,
            child: FittedBox(
              fit: BoxFit.contain,
              child: Center(
                child: Text(
                  'What shape is it?',
                  style: TextStyle(
                    color: Colors.black,
                    textBaseline: TextBaseline.ideographic,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(),
          ),
        ],
      ),
    );
  }

  Widget _questionBoard() {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: draggingModels.map((e) {
          return _questionWidget(e);
        }).toList(),
      ),
    );
  }

  Widget _questionWidget(DraggableModel model) {
    if (model.isAccepted) {
      return Container();
    }
    return Draggable(
      data: model.answer,
      childWhenDragging: emptyContainer(),
      feedback: draggableWidget(model.answer),
      child: draggableWidget(model.answer),
      onDragStarted: () {
        setState(() {
          model.isDragging = false;
        });
      },
      onDraggableCanceled: (v, o) {
        setState(() {
          model.isDragging = false;
        });
      },
      onDragCompleted: () {
        setState(() {
          model.isDragging = true;
        });
        widget.onCompleted(model.answer);
      },
      onDragEnd: (d) {
        setState(() {
<<<<<<< HEAD
          if (kDebugMode) {
            print(d.offset);
          }
          if (kDebugMode) {
            print(d.velocity);
          }
=======
>>>>>>> review
        });
      },
    );
  }

  Widget draggableWidget(String? char,
      {bool dragged = false, bool hidden = false}) {
    return Material(
      child: FittedBox(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: dragged ? Colors.white : const Color(0xFF8888FF),
          ),
          child: Center(
            child: Text(
              char ?? '',
              style: TextStyle(
                color: hidden ? Colors.transparent : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget emptyContainer({double width = 44}) {
    return Container(
      width: width,
      height: width,
      decoration: const BoxDecoration(
        color: Colors.transparent,
      ),
    );
  }

  Widget placeHolder({double width = 44}) {
    return SizedBox(
      height: width,
      width: width,
      child: const Center(
        child: Text(
          '___',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget answerView(DraggableModel model) {
    Image? image;
    if (model.image != null && model.image!.isNotEmpty) {
      try {
        var imagePath = assetCache.findImage(model.image!);
        File file = File(imagePath);
        image = Image(
          fit: BoxFit.contain,
          image: FileImage(file),
        );
      } on Exception {
        image = Image(
          fit: BoxFit.contain,
          image: NetworkImage(model.image!),
        );
      }
    }
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DragTarget(
            onLeave: (_) {
              setState(() {
                model.isAccepted = false;
              });
            },
            onWillAcceptWithDetails: (_) {
              setState(() {
                model.isAccepted = true;
              });
              return true;
            },
            onAcceptWithDetails: (_) {
              setState(() {
                model.isDragging = true;
                model.isAccepted = false;
              });
            },
            builder: (
              BuildContext context,
              List<Object?> candidateData,
              List<dynamic> rejectedData,
            ) {
              return Container(
                color: model.isAccepted ? Colors.white : Colors.white,
                child: draggableWidget(model.answer, hidden: !model.isDragging),
              );
            },
          ),
          const SizedBox(
            height: 8,
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(8),
              child: image ?? Container(),
            ),
          ),
        ],
      ),
    );
  }
}

class DragItem extends StatelessWidget {
  const DragItem({super.key,
    this.char,
    this.dragged = false,
    this.hidden = false,
  });

  final String? char;
  final bool hidden;
  final bool dragged;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: dragged ? Colors.white : const Color(0xFF8888FF),
        ),
        child: Center(
          child: Text(
            char ?? '',
            style: TextStyle(
              color: hidden ? Colors.transparent : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class DraggableModel {
  bool isDragging;
  bool isAccepted;
  String? answer;
  String? image;
  double top;
  double left;

  DraggableModel({
    this.isDragging = false,
    this.isAccepted = false,
    this.answer,
    this.image,
    this.top = 0,
    this.left = 0,
  });
}
