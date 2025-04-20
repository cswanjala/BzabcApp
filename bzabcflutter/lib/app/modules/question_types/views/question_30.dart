// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question30_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Q30Instance extends QBaseInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "30";

  late String image;
  late String wordbank;

  late List<String> ommitedWords;
  late String solution;

  Q30Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer == solution);
  }
}

class Question30Body extends StatefulWidget {
  Question30Body({
    super.key,
    required this.onTap,
    required this.controller,
  }) {
    Question30Controller? prevController;
    try {
      prevController = Get.find<Question30Controller>();
    // ignore: empty_catches
    } catch (e) {}

    if (prevController != null) {
      if (prevController.qInst.iteration != controller.qInst.iteration ||
          prevController.qInst.questionId != controller.qInst.questionId) {
        Get.replace(controller);
      }
    } else {
      Get.put(controller);
    }
  }

  final Function onTap;
  final Question30Controller controller;

  @override
  State<Question30Body> createState() => _Question30BodyState();
}

class _Question30BodyState extends State<Question30Body> {
  bool isLoading = true;
  QuizController quizController = Get.find<QuizController>();
<<<<<<< HEAD
  // ignore: prefer_typing_uninitialized_variables
  var smController;
=======
  dynamic smController;
>>>>>>> review

  var isCap = false.obs;
  var isSpecial = false.obs;
// 5481482948 <- mystery number, i have no idea what this means (Lucas)
<<<<<<< HEAD
  // ignore: prefer_typing_uninitialized_variables
  var keyController;

  //when we are working with multiple languages, use this to catch a passed parameter

  var target;
  // ignore: prefer_typing_uninitialized_variables
  var stateMachine;
=======
  dynamic keyController;

  //when we are working with multiple languages, use this to catch a passed parameter

  dynamic target;
  dynamic stateMachine;
>>>>>>> review

  List alphabet = [];

  //for letting the caps key know it needs to fire visually in the artboard we were just sent to
  dynamic justLanded;
  //number of keys to init before we fire a sending key's animation
  int keysInited = 0;
  int keyNumber = 37; //number of keys on the keyboard

  @override
  void initState() {
    //if set state machine name and location of keyboard.riv file appropriately based on language

    final language =
        (quizController.currentInstance?.keyboard ?? 'en').toLowerCase();

    switch (language) {
      case "en":
        target = RiveFiles.childkeyboardEN;
        stateMachine = "English Keyboard";
        break;
      case "fr":
        target = RiveFiles.childkeyboardFR;
        stateMachine = "French Keyboard";
        break;
      case "es":
        target = RiveFiles.childkeyboardES;
        stateMachine = "Spanish Keyboard";
        break;
      case "de":
        target = RiveFiles.childkeyboardDE;
        stateMachine = "German Keyboard";
        break;
      case "pt":
        target = RiveFiles.childkeyboardPT;
        stateMachine = "Brazilian Portuguese Keyboard";
        break;
      case "uk":
        target = RiveFiles.childkeyboardUK;
        stateMachine = "Ukrainian Keyboard";
        keyNumber = 42;
        break;
    }

    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //building the UI layout, invoking the keyboard
    widget.controller.onBody();
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                        height: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: Colors.white,
                        ),
                        padding: const EdgeInsets.all(6),
                        margin: const EdgeInsets.all(14),
                        child: BuildQuestionRiveOrImage(
                          resourceUrl: widget.controller.imageUrl,
                          riveBoard: "Multiple_Choice",
                          template: widget.controller.template,
                        )),
                  ),
                  Expanded(
                    child: Container(
                        height: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: Colors.white,
                        ),
                        padding: const EdgeInsets.all(6),
                        margin: const EdgeInsets.all(14),
                        child: BuildQuestionRiveOrImage(
                          resourceUrl: widget.controller.wordsImageUrl,
                          riveBoard: "Multiple_Choice",
                          template: widget.controller.template,
                        )),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: SizedBox(
                //  color: Colors.red,
                width: context.isPhone
                    ? constraints.maxWidth
                    : constraints.maxWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                      ),
                      height: 10.h,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                      ),
                      child: Center(
                        child: Obx(
                          () => Text(
                            widget.controller.currentText.value,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 7.h,
                              fontWeight: FontWeight.w600,
                              fontFamily: FontConstants.bzabcFontFamily,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    Obx(
                      () => keyboard1(isCap.value, isSpecial.value),
                    ),
                  ],
                ),
              ).marginSymmetric(horizontal: 20),
            ),
          ],
        );
      },
    );
  }

  void _onInit(Artboard artboard) {
    //This is a post-initialization function to set up the keyboard
    smController = StateMachineController.fromArtboard(
      artboard,
      stateMachine,
      onStateChange: (stateMachineName, stateName) {
        //the state changes each time a key is pressed
        _keyPicker(stateMachineName, stateName);
      },
    ) as StateMachineController;
    artboard.addController(smController);
  }

  void _type(String toType) {
    //a helper method that adds a character to the answer string
    alphabet.add(toType);
    widget.controller.textEditingController.text = alphabet.join('');
  }

  _keyChange(String stateMachine, String stateName) {
    //a helper method that is used to convert from the position of a special character to a normal character on the keyboard

    switch (stateMachine) {
      case "English Keyboard":
      case "Ukrainian Keyboard":
        return stateName;
      case "French Keyboard":
        switch (stateName) {
          case "é":
            return 'Q';
          case "è":
            return 'W';
          case "ê":
            return 'E';
          case "ë":
            return 'R';
          case "à":
            return 'A';
          case "â":
            return 'S';
          case "î":
            return 'I';
          case "ï":
            return 'K';
          case "ô":
            return 'O';
          case "ù":
            return 'T';
          case "û":
            return 'Y';
          case "ü":
            return 'U';
          case "œ":
            return 'P';
          case "ç":
            return 'C';
          default:
            return stateName;
        }
      case "Spanish Keyboard":
        switch (stateName) {
          case "é":
            return 'E';
          case "á":
            return 'A';
          case "í":
            return "I";
          case "ó":
            return 'O';
          case "ú":
            return 'Y';
          case "ü":
            return 'U';
          case "ñ":
            return 'N';
          case "¿":
            return 'L';
          case '¡':
            return 'K';
          default:
            return stateName;
        }
      case "German Keyboard":
        switch (stateName) {
          case "ä":
            return 'A';
          case "ö":
            return 'O';
          case "ü":
            return 'U';
          case 'ẞ':
            return 'S';
          case "SS":
            return 'S';
          default:
            return stateName;
        }
      case "Brazilian Portuguese Keyboard":
        switch (stateName) {
          case "é":
            return 'E';
          case "ê":
            return 'R';
          case "á":
            return 'A';
          case "à":
            return 'S';
          case "â":
            return 'D';
          case "ã":
            return 'F';
          case "í":
            return "I";
          case "ó":
            return 'O';
          case "ô":
            return 'P';
          case "õ":
            return 'L';
          case "ú":
            return 'U';
          case "ç":
            return 'C';
          default:
            return stateName;
        }
    }
  }

  _keyPicker(String stateMachine, String stateName) {
    //determines what action to take based on a keypress

    if (justLanded != null) {
      //check if we are initializing still
      keysInited++;
      if (keysInited >= keyNumber) {
        //number of total keys
        if (stateName == "Idle") {
          debugPrint(stateMachine);
          debugPrint(justLanded);
          //if we're about to finish inisializing, fire the animation for they key that changed artboards
          var targetName = _keyChange(stateMachine, justLanded) +
              "_Button"; //get the input for the right button to fire
          debugPrint(targetName);
          SMITrigger tar =
              smController.findInput<bool>(targetName) as SMITrigger;
          tar.fire();
        } else {
          justLanded = null;
        }
      }
      return;
    }

    switch (stateName) {
      case "Idle": //on initialization, everythinbg shifts to idle states, and that will clog the screen if we let it!
      case "Caps_Landing":
      case "Grey": //Grey keys serve no function
        break;
      case "Enter":
      case "ok": //enter or ok confirms answer
        widget.onTap(widget.controller.currentText.value);
        break;
      case "Arrow up": //toggle caps. note: Animation doesn't play for case shifts because it changes artboards.
        justLanded = stateName;
        keysInited = 0;
        isCap.value = !isCap.value;
        break;
      case "Special": //toggle special characters in some languages
        justLanded = stateName;
        keysInited = 0;
        isSpecial.value = !isSpecial.value;
        break;
      case "Delete": //backspace, remove previous character
        alphabet.removeLast();
        widget.controller.textEditingController.text = alphabet.join('');
        break;
      case "Space": //all punctuation just adds that punctuation as next value
        _type(' ');
        break;
      case "Point":
        _type('.');
        break;
      case "Question":
        _type('?');
        break;
      case "Upsidedown Question":
        _type('¿');
        break;
      case "Exclamation":
        _type('!');
        break;
      case "Upsidedown Exclamation":
        _type('¡');
        break;
      case "Quotes":
        _type("'");
        break;
      default: //adds the name of the state being shifted to as the next value, adjusted for case. This pulls the state name from Rive.
        if (isCap == true) {
          justLanded = stateName;
          keysInited = 0;
          _type(stateName.toUpperCase());
          isCap.value = false;
        } else {
          _type(stateName.toLowerCase());
        }
        if (isSpecial.value == true) {
          justLanded = stateName;
          keysInited = 0;
          isSpecial.value = false;
        }
        break;
    }
  }

  Widget keyboard1(bool isUpper, bool isSpecial) {
    //Draw the keyboard
    return SizedBox(
      height: 40.h, //This is the height and width the last implementation used
      width: Get.width,
      child: Center(
        child: RiveAnimation.asset(
          //There is a chance that there's a better way to load this, but i think a better app-wide loading fix is needed
          target,
          artboard: isUpper //select appropriate artboard
              ? isSpecial
                  ? 'keyboard capital accents'
                  : 'keyboard capital letters'
              : isSpecial
                  ? 'keyboard small accents'
                  : 'keyboard small letters',
          stateMachines: [stateMachine],
          onInit: _onInit,
        ),
      ),
    );
  }
}
