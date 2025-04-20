
## June 13
- questionInstance parameter in question30_controller.dart, question40_controller.dart, question50_controller.dart
- controller.onBody(); in body() of all qt dart files:
  question_10.dart
  question_11.dart
  question_13.dart
  question_20.dart
  question_21.dart
  question_22.dart
  question_30.dart
  question_40.dart
  question_50.dart
  question_70.dart
  question_math.dart
- Replace onInit()  with onBody() in question_controller.dart
- Get.put is utilized to insert Controller for qt30, qt40 and qt50
- Removed genetics <Q extends QuestionInstance> from question40_controller.dart & question50_controller.dart 
- description is aligned to the left with a fontsize 1.9w in info_container.dart
- quizController.update(); in question_math.dart

## June 12
- Introduced a key constructor in class BaseView in base_view.dart
- dynamic? is not necessary in base_view.dart
- Removed unnecessary parameter, questionInstance, in question30_controller.dart
- Removed unnecessary parameter, questionInstance, in question40_controller.dart
- Removed unnecessary parameter, questionInstance, in question50_controller.dart
- Supply external field Q? questionInstance; in question_controller.dart
- lazyPut<QuestionController> in _questionPanel() in quizscreen.dart
- Removed unnecessary GetBuilder() from _questionPanel() in quizscreen.dart
- Removed Get.delete<QuestionController>(); & Get.lazyPut<QuestionController>(
  from QuestionContainer.build() in quizscreen.dart
- Call controller.onBody(); instead of controller.onInit();  
--
- divisionAnswers({required bool showAns, double? fontSize}) in question_math.dart
- Key constructor in class QuestionMathBody in question_math.dart
- Key constructor in class QuizScreen in quizscreen.dart
- Updated _divisionLayout() in solve_container.dart
- BorderRadius.all(Radius.circular(10)), in class SolveContainer
- if (mounted) { for initialize() in star_animation.dart

## June 10
- Adjust fontSize depending on solution's length in solve_container.dart
- double.tryParse(keyValue) == null to ignore non-numbers in question_math.dart
- prevValue = (double.tryParse( to prevent errors in calculator_controller.dart
- Replaced FlatButton with TextButton in calculator.dart

## June 09
- Introduced the multidimensional array/List, answers
- BUGFIX: Reintroduced setContainer(SolveContainer con) function
- Widget InkWell inserted into widget, answerWidget
- BUGFIX: _gamePlayController = null; //.dispose(); in star_animation.dart
- Renamed artboard to artBoard in timer_animation.dart

## June 08
- Division(); now in a static variable
- Multi-dimensional List, answers in question_math.dart
- Utilized _correctAnswerContainer() in solve_container.dart
- BUGFIX: Local variable courseTemplate for controller.template; in question_21.dart

## June 07
- tryParse() now used in calculator_controller.dart
- Flexible() now used in info_container.dart
- tryParse() and fontSize * 0.05  in question_math.dart
- Ready for gt100 in question_meta.dart
- Removed sublist.forEach((element) {}); in quiz_controller.dart
- Flexible(flex: 3, in solve_container.dart

## June 06
- page: () => QuizScreen(), repeated in app_pages.dart
- Deleted test_calculator_v3.riv
- Modified class CalculatorLayout in calculator.dart
- lazyPut CalculatorController in calculator_binding.dart
- Renamed class MathQuestionController to CalculatorController in calcualor_controller.dart
- New _setValue() and setCallBack() in class CalculatorController
- Deleted calculator_animation.dart
- ans: '  '.obs, in game_question.dart
- Incorporated new calculator, CalculatorLayout(), into question_math.dart
- Removed Positioned widgets and lazyPut CalculatorController in quizscreen.dart
- Rx<String>? ans; and QMathInstance? questionInstance parameter in solve_container.dart
- MainAxisAlignment.spaceBetween for status_stars.dart
- Removed InkWell widget from star_animation.dart

## June 03
- New divisionAnswers() and _gridLayout() functions in question_math.dart
- Enhanced _makeGrid() function in question_meta.dart
- Improved _divisionLayout() function in solve_container.dart

## June 01,
- Introduced 'long_division_carryover.png';
- Introduced long_division.dart
- Widget _divisionLayout() in solve_container.dart

## May 31,
- Introduced long_division_symbol.png file
- Takes in qt110 and qt120 from JSON 
- String? title is now optional in class SolveContainerDivision
- Deleted file, solve_containe_division.dart

## May 29,
- New test_calcul.ator_v3.riv
- class QMathMeta extends QTypeMeta 
- class QMathInstance extends QBaseInstance 
- New calculator_animation.dart
- New question_math.dart with class QuestionMathBody
- bool reportError() in class ApplicationProperties
- String? title; in class SolveContainer
- class QMathInstance in question_math.dart
- New rive_utils.dart

## May 24,
- Removed the package, Catcher().
- Recreated branch, dev_gtfp, from dev branch.  
- Adjust in quizscreen.dart to show point numbers.
  flex: 3, child: _buildPhoneRightPanel(context), 

## May 23,
- SilentReportMode() on certain exceptions for the Catcher package in main.dart.
  We don't want the user to see just errors--only the developers.

## May 21, 
- navigationRoute: Routes.ParentDashboard, in login_controller.dart
  https://trello.com/c/t2TpLxJ7/3-navigate-to-adult-zone-right-after-sign-in
- Deleted the files, main_dev.dart and main_prod.dart replaced by main.dart

## May 19, 2022
- class ApplicationProperties: changed init() to onInit()
  From Get.putAsync(() async => ApplicationProperties().init() to Get.lazyPut(() => ApplicationProperties()
- In learner_details_controller.dart: Changed in _handleCoursesFetch() to myCoursesData.addAll(response.data.data);

## May 18, 2022
- Changed version number in pubspec.yaml to 0.1.0 to conform to semantic numbering convention
- Introduced the error handler package, Catcher
- _applicationProperties.reportError(e); to silently report errors in Production.
- kDebugMode && controller.errorMessage.isNotEmpty in base_view.dart