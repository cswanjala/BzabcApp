// ignore_for_file: empty_catches, must_be_immutable

import 'package:auto_size_text/auto_size_text.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_math.dart';
import 'package:flutter/foundation.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bzabcflutter/app/core/utils/long_division.dart';
import 'package:flutter/services.dart';

class SolveContainerController extends RxController {
  SolveContainerController(this.questionId, this.iteration);
  final String? questionId;
  final int? iteration;
  var answer = ''.obs;

  @override
  void onClose() {
    super.onClose();

    answer.close();
  }
}

class SolveContainer extends AppWidgetState {
  SolveContainer({
    super.key,
    this.title,
    this.firstValue,
    this.secondValue,
    this.operator,
    this.questionInstance,
    this.fontSize,
    this.actualAns,
    this.isTrueAns = true,
  }) {
    SolveContainerController? prevController;
    try {
      prevController = Get.find<SolveContainerController>();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    if (prevController != null) {
      if (prevController.questionId != questionInstance?.questionId ||
          prevController.iteration != questionInstance?.iteration) {
        Get.replace(SolveContainerController(
            questionInstance?.questionId, questionInstance?.iteration));
      }
    } else {
      Get.put(SolveContainerController(
          questionInstance?.questionId, questionInstance?.iteration));
    }
  }

  final String? title;
  get controller => Get.find<SolveContainerController>();

  final int? firstValue; //dividened
  final int? secondValue; //divisor
  final String? operator;
  final QMathInstance? questionInstance;

  final double? fontSize;
  final String? actualAns;
  final bool isTrueAns;

  List<List<int>> table = [];
  ValueNotifier<List<List<int>>> gridAnswers = ValueNotifier([]);
  int omitNumber = 0;
  List<List<dynamic>> omitCells = [];
  double gridHeightScale = -1;
  double gridWidthScale = -1;
  ValueNotifier<List<int>> selectedGrid = ValueNotifier<List<int>>([-1, -1]);
  List<List<int>> answerGrid = [];

  String get answer => controller.answer.value;

  dynamic smController;
<<<<<<< HEAD
  dynamic  smControllerA;
=======
  dynamic smControllerA;
>>>>>>> review
  dynamic firstController;
  RiveFile? _riveFile;

  String board =
      "Three Field Division"; //default to three field, will likely be changed at runtime

  List<String> answers = List<String>.filled(7, "");
  List<String> solutions = List<String>.filled(7, "");

  List<int> shift = [0, 0, 0, 0, 0, 0];
  int answerLength =
      3; //default to size three, will likely be changed at runtime
  final bool reverseType = false;

  SMINumber?
      dividendOnes; //all of these are required input fields for the very busy rive file attached
  SMINumber? dividendTens;
  SMINumber? dividendHundreds;
  SMINumber? divisorOnes;
  SMINumber? divisorTens;
  SMINumber? divisorHundreds;
  SMINumber? quotientOnes;
  SMINumber? quotientTens;
  SMINumber? quotientHundreds;
  SMINumber? firstOnes;
  SMINumber? firstTens;
  SMINumber? firstHundreds;
  SMINumber? secondOnes;
  SMINumber? secondTens;
  SMINumber? secondHundreds;
  SMINumber? thirdOnes;
  SMINumber? thirdTens;
  SMINumber? thirdHundreds;
  SMINumber? fourthOnes;
  SMINumber? fourthTens;
  SMINumber? fourthHundreds;
  SMINumber? fifthOnes;
  SMINumber? fifthTens;
  SMINumber? fifthHundreds;
  SMINumber? sixthOnes;
  SMINumber? sixthTens;
  SMINumber? sixthHundreds;
  SMINumber? firstShift;
  SMINumber? secondShift;
  SMINumber? thirdShift;
  SMINumber? fourthShift;
  SMINumber? fifthShift;
  SMINumber? sixthShift;
  SMINumber? boxSelected;

  SMINumber? dividendOnesA; //inputs for correct answer field
  SMINumber? dividendTensA;
  SMINumber? dividendHundredsA;
  SMINumber? divisorOnesA;
  SMINumber? divisorTensA;
  SMINumber? divisorHundredsA;
  SMINumber? quotientOnesA;
  SMINumber? quotientTensA;
  SMINumber? quotientHundredsA;
  SMINumber? firstOnesA;
  SMINumber? firstTensA;
  SMINumber? firstHundredsA;
  SMINumber? secondOnesA;
  SMINumber? secondTensA;
  SMINumber? secondHundredsA;
  SMINumber? thirdOnesA;
  SMINumber? thirdTensA;
  SMINumber? thirdHundredsA;
  SMINumber? fourthOnesA;
  SMINumber? fourthTensA;
  SMINumber? fourthHundredsA;
  SMINumber? fifthOnesA;
  SMINumber? fifthTensA;
  SMINumber? fifthHundredsA;
  SMINumber? sixthOnesA;
  SMINumber? sixthTensA;
  SMINumber? sixthHundredsA;
  SMINumber? firstShiftA;
  SMINumber? secondShiftA;
  SMINumber? thirdShiftA;
  SMINumber? fourthShiftA;
  SMINumber? fifthShiftA;
  SMINumber? sixthShiftA;
  SMIBool? correct;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    final operator = this.operator ?? questionInstance?.operator ?? '';
    var firstValue = this.firstValue;
    var secondValue = this.secondValue;

    table = [
      for (var sublist in questionInstance!.table) [...sublist]
    ];

    for (int i = 0; i < table.length; i++) {
      List<int> innerList = [];
      for (int j = 0; j < table[i].length; j++) {
        innerList.add(table[i][j]);
      }
      answerGrid.add(innerList);
    }

    omitCells = questionInstance!.omitCells;
    if (questionInstance != null) {
      firstValue ??= int.tryParse(questionInstance!.firstValue) ?? 0;
      secondValue ??= int.tryParse(questionInstance!.secondValue) ?? 0;
      // Supply the controller this Widget to change it's UI.
      questionInstance?.setContainer(this);
    }
    final quizController = Get.find<QuizController>();
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.headerBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          title != null
              ? Container(
                  //width: double.infinity,
                  height: 100.h * 0.11,
                  padding: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                    color: AppColors.headerBlue,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  alignment: Alignment.center,
                  child: ThemeText.body(
                    title!,
                    fontSize: 3.8.w,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                )
              : const SizedBox(),
          Obx(
            () => Flexible(
              flex: 2,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                padding: EdgeInsets.all(quizController.isTrueAns.value ? 0 : 0),
                child: operator != '/'
                    ? table.isEmpty
                        ? _horizontalLayout(
                            firstValue!,
                            operator,
                            secondValue!,
                            !quizController.isTrueAns.value,
                          )
                        : _gridLayout(
                            table,
                            !quizController.isTrueAns.value,
                          )
                    : _divisionLayout(
                        firstValue!,
                        secondValue!,
                        (quizController.isAnswered &&
                            answers.toString() != solutions.toString()),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Supply the correct answer if answered wrong.
  Widget _correctAnswerContainer(
    int firstValue,
    String operator,
    int secondValue,
    String solution,
  ) {
    final size = controller.answer.value.trim().length > 1 ? 0.065 : 0.08;
    final fontSize = ScreenHelpers.isMobile ? 40.w * size : 100.w * size;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ThemeText.body(
            'Correct Answer',
            fontSize: 100.w * (isMobile ? 0.02 : 0.03),
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          ThemeText.body(
            '$firstValue $operator $secondValue = $solution',
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget _horizontalLayout(
      int firstValue, String operator, int secondValue, bool showAns) {
    return Padding(
      padding: EdgeInsets.all(showAns ? 0 : 15),
      child: Column(
        children: [
          if (showAns)
            Expanded(
              child: _correctAnswerContainer(
                firstValue,
                operator,
                secondValue,
                questionInstance?.solution ?? ' ',
              ),
            ),
          Expanded(
            child: Center(
              child: Obx(
                () => AutoSizeText.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '$firstValue $operator $secondValue = '),
                      TextSpan(
                        text: answer.isEmpty ? '1' : answer,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          backgroundColor: AppColors.ansContainerBg,
                          color: answer.isEmpty
                              ? Colors.transparent
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  style: const TextStyle(
                    fontSize: 100,
                    fontWeight: FontWeight.w500,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                  maxLines: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onRiveInit(Artboard artboard, int dividend, int divisor, bool showAns) {
    //This is a post-initialization function to set up the keyboard
    if (!showAns) {
      smController = StateMachineController.fromArtboard(
        artboard,
        "State Machine",
      ) as StateMachineController;
      artboard.addController(smController);
//assign all inputs to the rive file
      dividendOnes =
          smController.findInput<double>("dividend ones") as SMINumber;
      dividendTens =
          smController.findInput<double>("dividend tens") as SMINumber;
      dividendHundreds =
          smController.findInput<double>("dividend hundreds") as SMINumber;

      divisorOnes = smController.findInput<double>("divisor ones") as SMINumber;
      divisorTens = smController.findInput<double>("divisor tens") as SMINumber;
      divisorHundreds =
          smController.findInput<double>("divisor hundreds") as SMINumber;

      quotientOnes =
          smController.findInput<double>("quotient ones") as SMINumber;
      quotientTens =
          smController.findInput<double>("quotient tens") as SMINumber;
      quotientHundreds =
          smController.findInput<double>("quotient hundreds") as SMINumber;

      firstOnes =
          smController.findInput<double>("first field ones") as SMINumber;
      firstTens =
          smController.findInput<double>("first field tens") as SMINumber;
      firstHundreds =
          smController.findInput<double>("first field hundreds") as SMINumber;

      secondOnes =
          smController.findInput<double>("second field ones") as SMINumber;
      secondTens =
          smController.findInput<double>("second field tens") as SMINumber;
      secondHundreds =
          smController.findInput<double>("second field hundreds") as SMINumber;

      thirdOnes =
          smController.findInput<double>("third field ones") as SMINumber;
      thirdTens =
          smController.findInput<double>("third field tens") as SMINumber;
      thirdHundreds =
          smController.findInput<double>("third field hundreds") as SMINumber;

      fourthOnes =
          smController.findInput<double>("fourth field ones") as SMINumber;
      fourthTens =
          smController.findInput<double>("fourth field tens") as SMINumber;
      fourthHundreds =
          smController.findInput<double>("fourth field hundreds") as SMINumber;

      fifthOnes =
          smController.findInput<double>("fifth field ones") as SMINumber;
      fifthTens =
          smController.findInput<double>("fifth field tens") as SMINumber;
      fifthHundreds =
          smController.findInput<double>("fifth field hundreds") as SMINumber;

      sixthOnes =
          smController.findInput<double>("sixth field ones") as SMINumber;
      sixthTens =
          smController.findInput<double>("sixth field tens") as SMINumber;
      sixthHundreds =
          smController.findInput<double>("sixth field hundreds") as SMINumber;

      firstShift = smController.findInput<double>("first shift") as SMINumber;
      secondShift = smController.findInput<double>("second shift") as SMINumber;
      thirdShift = smController.findInput<double>("third shift") as SMINumber;
      fourthShift = smController.findInput<double>("fourth shift") as SMINumber;
      fifthShift = smController.findInput<double>("fifth shift") as SMINumber;
      sixthShift = smController.findInput<double>("sixth shift") as SMINumber;

      boxSelected = smController.findInput<double>("box selected") as SMINumber;

      _initValues(
          dividend, divisor, showAns, smController); //initialize artboard
    } else {
      smControllerA = StateMachineController.fromArtboard(
        artboard,
        "State Machine",
      ) as StateMachineController;
      artboard.addController(smControllerA);

      dividendOnesA =
          smControllerA.findInput<double>("dividend ones") as SMINumber;
      dividendTensA =
          smControllerA.findInput<double>("dividend tens") as SMINumber;
      dividendHundredsA =
          smControllerA.findInput<double>("dividend hundreds") as SMINumber;

      divisorOnesA =
          smControllerA.findInput<double>("divisor ones") as SMINumber;
      divisorTensA =
          smControllerA.findInput<double>("divisor tens") as SMINumber;
      divisorHundredsA =
          smControllerA.findInput<double>("divisor hundreds") as SMINumber;

      quotientOnesA =
          smControllerA.findInput<double>("quotient ones") as SMINumber;
      quotientTensA =
          smControllerA.findInput<double>("quotient tens") as SMINumber;
      quotientHundredsA =
          smControllerA.findInput<double>("quotient hundreds") as SMINumber;

      firstOnesA =
          smControllerA.findInput<double>("first field ones") as SMINumber;
      firstTensA =
          smControllerA.findInput<double>("first field tens") as SMINumber;
      firstHundredsA =
          smControllerA.findInput<double>("first field hundreds") as SMINumber;

      secondOnesA =
          smControllerA.findInput<double>("second field ones") as SMINumber;
      secondTensA =
          smControllerA.findInput<double>("second field tens") as SMINumber;
      secondHundredsA =
          smControllerA.findInput<double>("second field hundreds") as SMINumber;

      thirdOnesA =
          smControllerA.findInput<double>("third field ones") as SMINumber;
      thirdTensA =
          smControllerA.findInput<double>("third field tens") as SMINumber;
      thirdHundredsA =
          smControllerA.findInput<double>("third field hundreds") as SMINumber;

      fourthOnesA =
          smControllerA.findInput<double>("fourth field ones") as SMINumber;
      fourthTensA =
          smControllerA.findInput<double>("fourth field tens") as SMINumber;
      fourthHundredsA =
          smControllerA.findInput<double>("fourth field hundreds") as SMINumber;

      fifthOnesA =
          smControllerA.findInput<double>("fifth field ones") as SMINumber;
      fifthTensA =
          smControllerA.findInput<double>("fifth field tens") as SMINumber;
      fifthHundredsA =
          smControllerA.findInput<double>("fifth field hundreds") as SMINumber;

      sixthOnesA =
          smControllerA.findInput<double>("sixth field ones") as SMINumber;
      sixthTensA =
          smControllerA.findInput<double>("sixth field tens") as SMINumber;
      sixthHundredsA =
          smControllerA.findInput<double>("sixth field hundreds") as SMINumber;

      firstShiftA = smControllerA.findInput<double>("first shift") as SMINumber;
      secondShiftA =
          smControllerA.findInput<double>("second shift") as SMINumber;
      thirdShiftA = smControllerA.findInput<double>("third shift") as SMINumber;
      fourthShiftA =
          smControllerA.findInput<double>("fourth shift") as SMINumber;
      fifthShiftA = smControllerA.findInput<double>("fifth shift") as SMINumber;
      sixthShiftA = smControllerA.findInput<double>("sixth shift") as SMINumber;

      correct = smControllerA.findInput<bool>("showAns") as SMIBool;
      _initValues(
          dividend, divisor, showAns, smControllerA); //initialize artboard
    }
  }

  void _initValues(int dividend, int divisor, bool showAns, var smControl) {
    riveTextInput(dividend.toString(), 8,
        smControl); //this displays the dividend/divisor for the question
    riveTextInput(divisor.toString(), 7, smControl);
    if (!showAns) {
      firstShift?.change(shift[0]
          .toDouble()); //these are done to shift values to the right/left
      secondShift?.change(shift[1].toDouble());
      thirdShift?.change(shift[2].toDouble());
      fourthShift?.change(shift[3].toDouble());
      fifthShift?.change(shift[4].toDouble());
      sixthShift?.change(shift[5].toDouble());

      for (int i = 0; i < 7; i++) {
        if (answers[i] != "") {
          riveTextInput(answers[i], i, smControl);
        }
      }
    }
    if (showAns) {
      firstShiftA?.change(shift[0]
          .toDouble()); //these are done to shift values to the right/left
      secondShiftA?.change(shift[1].toDouble());
      thirdShiftA?.change(shift[2].toDouble());
      fourthShiftA?.change(shift[3].toDouble());
      fifthShiftA?.change(shift[4].toDouble());
      sixthShiftA?.change(shift[5].toDouble());
      //this is done to display correct answers
      correct?.change(true);
      riveTextInput(solutions[0], 0, smControl);
      riveTextInput(solutions[1], 1, smControl);
      riveTextInput(solutions[2], 2, smControl);
      riveTextInput(solutions[3], 3, smControl);
      riveTextInput(solutions[4], 4, smControl);
      riveTextInput(solutions[5], 5, smControl);
      riveTextInput(solutions[6], 6, smControl);
    }
  }

  void riveTextInput(String value, int box, var smControl) {
    //handles inputting digits into rive boxes.
    SMINumber? ones;
    SMINumber? tens;
    SMINumber? hundreds;
    if (smControl == smController) {
      ones = divisorOnes;
      tens = divisorOnes;
      hundreds = divisorOnes;

      switch (box) {
        case 0: //gets the correct input box
          ones = quotientOnes;
          tens = quotientTens;
          hundreds = quotientHundreds;
          break;
        case 1:
          ones = firstOnes;
          tens = firstTens;
          hundreds = firstHundreds;
          break;
        case 2:
          ones = secondOnes;
          tens = secondTens;
          hundreds = secondHundreds;
          break;
        case 3:
          ones = thirdOnes;
          tens = thirdTens;
          hundreds = thirdHundreds;
          break;
        case 4:
          ones = fourthOnes;
          tens = fourthTens;
          hundreds = fourthHundreds;
          break;
        case 5:
          ones = fifthOnes;
          tens = fifthTens;
          hundreds = fifthHundreds;
          break;
        case 6:
          ones = sixthOnes;
          tens = sixthTens;
          hundreds = sixthHundreds;
          break;
        case 7:
          ones = divisorOnes;
          tens = divisorTens;
          hundreds = divisorHundreds;
          break;
        case 8:
          ones = dividendOnes;
          tens = dividendTens;
          hundreds = dividendHundreds;
          break;
      }
    } else {
      ones = divisorOnesA;
      tens = divisorOnesA;
      hundreds = divisorOnesA;

      switch (box) {
        case 0: //gets the correct input box
          ones = quotientOnesA;
          tens = quotientTensA;
          hundreds = quotientHundredsA;
          break;
        case 1:
          ones = firstOnesA;
          tens = firstTensA;
          hundreds = firstHundredsA;
          break;
        case 2:
          ones = secondOnesA;
          tens = secondTensA;
          hundreds = secondHundredsA;
          break;
        case 3:
          ones = thirdOnesA;
          tens = thirdTensA;
          hundreds = thirdHundredsA;
          break;
        case 4:
          ones = fourthOnesA;
          tens = fourthTensA;
          hundreds = fourthHundredsA;
          break;
        case 5:
          ones = fifthOnesA;
          tens = fifthTensA;
          hundreds = fifthHundredsA;
          break;
        case 6:
          ones = sixthOnesA;
          tens = sixthTensA;
          hundreds = sixthHundredsA;
          break;
        case 7:
          ones = divisorOnesA;
          tens = divisorTensA;
          hundreds = divisorHundredsA;
          break;
        case 8:
          ones = dividendOnesA;
          tens = dividendTensA;
          hundreds = dividendHundredsA;
          break;
      }
    }

    double returnOnesNum;
    double returnTensNum;
    double returnHundredsNum;

    if (value.length < 3) {
      //divides the digit between the three fields of each input box (hundreds/tens/ones)
      returnOnesNum = -1;
    } else {
      returnOnesNum = value[2].toDouble();
    }

    if (value.length < 2) {
      returnTensNum = -1;
    } else {
      returnTensNum = value[1].toDouble();
    }

    if (value.isEmpty) {
      returnHundredsNum = -1;
    } else {
      returnHundredsNum = value[0].toDouble();
    }

    ones?.change(returnOnesNum);
    tens?.change(returnTensNum);
    hundreds?.change(returnHundredsNum);
  }

  Future<void> _buildSolution(int dividend, int divisor) async {
    //gets the correct solution to the question and formats it right
    final math = Division();
    List<int> _tempSolutions =
        math.longDivision(dividend, divisor); //data we need for answers

    var _fieldsNumber = _tempSolutions.length - 4; //1, 2, or 3, for q length
    answerLength = _tempSolutions[0].toString().length;

    switch (_fieldsNumber) {
      //select how long the question is
      case 1:
        board = "One Field Division";
        break;
      case 2:
        board = "Two Field Division";
        break;
      case 3:
        board = "Three Field Division";
        break;
    }

    solutions[0] = _tempSolutions.last.toString(); //gets the quotient
    while (solutions[0].length < _tempSolutions.first.toString().length) {
      solutions[0] = "0${solutions[0]}"; //pads the quotient with leading zeroes
    }
    for (int i = 0; i < _fieldsNumber; i++) {
      //gets every odd value
      solutions[(i * 2) + 1] = _tempSolutions[i + 2].toString();
    }

    int _prev = 0;
    for (int i = 1; i < _fieldsNumber; i++) {
      //gets every even value
      if (i == 1) {
        int _sub = _tempSolutions[i + 1];
        int _len = _sub.toString().length;
        int _base = _tempSolutions[0].toString().substring(_prev, _len).toInt();
        _prev = _prev + _len;
        bool _next = (_tempSolutions[0].toString().length > _len);
        String _temp = (_base - _sub).toString();
        if (_next) _temp = _temp + _tempSolutions[0].toString()[_len];
        solutions[i * 2] = _temp;
      } else {
        int _prev = solutions[i * 2 - 1].toInt();
        int _prev2 = solutions[i * 2 - 2].toInt();
        int _temp = _prev2 - _prev;
        solutions[i * 2] = _temp.toString() + _tempSolutions[0].toString()[2];
      }
    }

    solutions[_fieldsNumber * 2] =
        _tempSolutions[_fieldsNumber + 2].toString(); //gets the remainder

    int _initialConsideration = 0;

    String _divi = dividend
        .toString(); //determines how many of digits of the dividend we initally consider
    if (_divi.length == 2) {
      if (_divi[0].toInt() / divisor < 1) _initialConsideration = 1;
    } else if (_divi.length == 3) {
      if (_divi[0].toInt() / divisor < 1) {
        if ((_divi[0] + _divi[1]).toInt() / divisor < 1) {
          _initialConsideration = 2;
        } else {
          _initialConsideration = 1;
        }
      }
    }

    for (int i = 1; i <= _fieldsNumber * 2; i++) {
      //determines how much to shift each value over to the right or left.
      if (i.isOdd) {
        //handles odd values (multiplication/division)
        String _prev;
        if (i == 1) {
          _prev = dividend.toString().substring(0, _initialConsideration + 1);
        } else {
          _prev = solutions[i - 1];
        }
        shift[i - 1] = _prev.length -
            solutions[i]
                .length; //compares thge length of the previous string to the length of the product. adjusts for dividend portions.
      } else {
        //handles even values (subtraction)
        int _prev = solutions[i - 1].toInt();
        int _prev2;
        if (i == 2) {
          _prev2 = dividend
              .toString()
              .substring(0, _initialConsideration + 1)
              .toInt();
        } else {
          _prev2 = solutions[i - 2].toInt();
        }
        int _sub = _prev2 - _prev;
        shift[i - 1] = _prev.toString().length -
            _sub
                .toString()
                .length; //compares the length of the previous string to the length of the difference between strings
      }
    }

    if (_riveFile == null) {
      preload(); //preloads the rive file into cache the first time
    }
  }

  Future<void> preload() async {
    //preloads the rive file for multiple uses
    rootBundle.load('assets/rive/long_division.riv').then(
      (data) async {
        // Load the RiveFile from the binary data.
        _riveFile = RiveFile.import(data);
      },
    );
  }

  Widget _divisionLayout(int firstValue, int secondValue, bool showAns) {
    return FutureBuilder(
        future: _buildSolution(firstValue, secondValue),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Row(
              children: [
                if (showAns)
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            height: double.infinity,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black,
                                width: 5,
                              ),
                            ),
                            child: RiveAnimation.direct(
                              _riveFile!,
                              artboard: board,
                              stateMachines: const ["State Machine"],
                              onInit: (artboard) => _onRiveInit(
                                  artboard, firstValue, secondValue, true),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(),
                        )
                      ],
                    ),
                  ),
                Expanded(
                    flex: 2,
                    child: RiveAnimation.direct(
                      _riveFile!,
                      artboard: board,
                      stateMachines: const ["State Machine"],
                      onInit: (artboard) =>
                          _onRiveInit(artboard, firstValue, secondValue, false),
                    )),
              ],
            );
          } else {
            return const SizedBox(
              height: double.infinity,
              width: double.infinity,
            );
          }
        });
  }

  Future<void> _buildGridSolution(bool isAnswered) async {
    if (!isAnswered) {
      if (omitCells.isNotEmpty) {
        for (int i = 0; i < omitCells.length; i++) {
          for (int j = 0; j < omitCells[0].length; j++) {
            if (omitCells[i][j] == 1) {
              table[i][j] = -1;
            }
          }
        }
      }

      if (table.length > 6 || table[0].length > 6) {
        //this scales the size of the actual cells
        gridHeightScale = 0.075 * table.length;
        gridWidthScale = 0.075 * table[0].length;
      } else {
        gridHeightScale = 0.10 * table.length;
        gridWidthScale = 0.10 * table[0].length;
      }
      for (int i = 0; i < table.length; i++) {
        //this copies a second grid to store the user's answers into
        List<int> innerList = [];
        for (int j = 0; j < table[i].length; j++) {
          innerList.add(table[i][j]);
        }
        gridAnswers.value.add(innerList);
      }
    }
  }

  Widget _buildGridItems(BuildContext context, int index, bool isAnswered) {
    int x, y = 0;
    int gridStateLength = table[0].length;
    x = (index ~/ gridStateLength);
    y = (index % gridStateLength);

    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth =
          constraints.maxWidth; // Adjust the padding or margins if needed
      double maxLength = 3;
      double calculatedFontSize = (maxWidth / maxLength);

      return table[x][y] != -1
          ? GridTile(
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(width: 1),
                    color: (() {
                      if (!isAnswered) {
                        return const Color.fromRGBO(253, 247, 185, 1);
                      } else {
                        return const Color.fromARGB(255, 172, 168, 163);
                      }
                    }())),
                child: Center(
                  child: Text(
                    gridAnswers.value[x][y].toString(),
                    style: TextStyle(
                      fontSize: calculatedFontSize,
                      fontWeight: FontWeight.w600,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            )
          : GridTile(
              child: GestureDetector(
                child: ValueListenableBuilder<List<int>>(
                  valueListenable: selectedGrid,
                  builder: ((context, value, child) {
                    return Container(
                        decoration: BoxDecoration(
                            border: Border.all(width: 1),
                            color: (() {
                              if (isAnswered) {
                                if (answerGrid[x][y] ==
                                    gridAnswers.value[x][y]) {
                                  return const Color.fromARGB(255, 58, 195, 78);
                                } else {
                                  return const Color.fromARGB(255, 195, 58, 58);
                                }
                              } else {
                                if (value[0] == x && value[1] == y) {
                                  return const Color.fromARGB(255, 190, 190, 255);
                                } else {
                                  return const Color.fromARGB(255, 246, 131, 0);
                                }
                              }
                            }())),
                        child: ValueListenableBuilder<List<List<int>>>(
                          valueListenable: gridAnswers,
                          builder: (context, value, child) {
                            return Center(
                                child: (() {
                              if (isAnswered == true) {
                                return Text(
                                  answerGrid[x][y].toString(),
                                  style: TextStyle(
                                    fontSize: calculatedFontSize,
                                    fontWeight: FontWeight.w600,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures()
                                    ],
                                  ),
                                );
                              } else if (value[x][y] != -1) {
                                return Text(
                                  value[x][y].toString(),
                                  style: TextStyle(
                                    fontSize: calculatedFontSize,
                                    fontWeight: FontWeight.w600,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures()
                                    ],
                                  ),
                                );
                              } else {
                                return Container();
                              }
                            }()));
                          },
                        ));
                  }),
                ),
                onTap: () {
                  selectedGrid.value = [x, y];
                },
              ),
            );
    });
  }

  Widget _gridLayout(List<List<int>> table, bool isAnswered) {
    return FutureBuilder(
      future: _buildGridSolution(isAnswered),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return SizedBox(
            height: double
                .infinity, //scaling cells if we have less than 7 cells wide and high
            width: double.infinity,
            child: FractionallySizedBox(
              heightFactor: gridHeightScale,
              widthFactor: gridWidthScale,
              child: Center(
                child: GridView.builder(
                  //builds the grid
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: table[0].length),
                  itemBuilder: (context, index) => _buildGridItems(
                      context, index, isAnswered), //build each cell
                  itemCount: table.length * table[0].length,
                ),
              ),
            ),
          );
        } else {
          return const SizedBox(
            height: double.infinity,
            width: double.infinity,
          );
        }
      },
    );
  }

/*   Widget answerWidget(
    String? value, {
    Color? color,
    TextAlign? textAlign,
    double? fontSize,
    required List<String> ansList,
    required Function(List<String> ans) onTap,
  }) {
    return Flexible(
      child: InkWell(
        onTap: () => onTap(ansList),
        child: Container(
          height: 30,
          color: color ?? AppColors.ansContainerBg,
          width: 100.w * (isMobile ? 0.085 : 0.085),
          child: Text(
            '${value ?? ''}',
            textAlign: textAlign ?? TextAlign.left,
            style: TextStyle(
              fontSize: fontSize ?? this.fontSize,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  } */
}
