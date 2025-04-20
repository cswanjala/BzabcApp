// ignore_for_file: unnecessary_nullable_for_final_variable_declarations, empty_catches, duplicate_ignore

import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/solve_container.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_progress_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/modules/course_details/controllers/course_details_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question12_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question30_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_100.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_11.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_110.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_12.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_13.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_21.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_22.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_30.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_40.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_50.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_51.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_60.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_70.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_math.dart';
import 'package:bzabcflutter/app/modules/quiz/model/mistake.dart';
import 'package:bzabcflutter/app/modules/quiz/model/quiz_report.dart';
import 'package:bzabcflutter/app/modules/quiz/model/update_score_data.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/countdown_controller.dart';
import 'package:get/get.dart';

import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:rive/rive.dart';

import '../../../network/exceptions/base_api_exception.dart';
import '../../question_types/views/question_20.dart';

class QuizController extends BaseController {
  QuizController() {
    _buildQuizFlow();
    //hasQSound.value = (currentInstance as QBaseInstance).sound.isNotEmpty;
  }

  final LocalDataSource _localDataSource =
      Get.find(tag: (LocalDataSource).toString());

  CountdownController countdownController = CountdownController(
      duration: const Duration(minutes: 5),
      onEnd: () {
        Navigator.of(Get.overlayContext!).pop();

        Get.back();
      });

  final _updateScoreMilisecondsDelay = 2200;

  String? playedQuestionId;
  Lesson? lesson = Get.arguments['lesson'];
  Classrooms classroom = Get.arguments['classroom'];
  Unit unit = Get.arguments['unit'];
  Future? assetLoad;
  final AssetCache? _assetCache = Get.find<AssetCache>();

  var hasQSound = false.obs;

  late CourseTemplate template;
  var questionCount = 0.obs;
  var cumulativeScore = 0.obs;
  var wrongCount = 0.obs;
  var totalCount = 0.obs;
  var progress = 0.0.obs;
  var isTimerHidden = true.obs;
  var isPausedManually = false.obs;
  UpdateScoreData? _updateScoreData;

  var setCompletedLoadingAnimation = false.obs;

  SystemSounds? _systemSounds = Get.find<SystemSounds>();

  late RiveAnimationController animationController;

  final pagingController = PagingController();

  final StudentCoursesRepository _studentCoursesRepository =
      Get.find(tag: (StudentCoursesRepository).toString());

  RxBool isTrueAns = true.obs;

  GlobalKey yellowStarKey = GlobalKey();
  GlobalKey blueStarKey = GlobalKey();

  Map<String, String> questionAnswers = {};

  Timer? timer;
  int questionTime = 0;
  DateTime startTime = DateTime.now();

  bool isAnswered = false;
  bool stopQuiz = false;

  int timerTimePassed = 0;
  List<Mistake> mistakes = [];

  List<QuestionInstance> _questions = [];

  int _currentIteration = 0;

  QuestionInstance? get currentInstance {
    if (_currentIteration < _questions.length) {
      return _questions[_currentIteration];
    }
    return null;
  }

  String get unitLessonInfo {
    return 'Unit ${classroom.getCourseTemplate().courseUnits.indexWhere((unitElement) => unitElement.unitId == unit.unitId) + 1}, Lesson ${unit.lessons.indexWhere((lessonElement) => lessonElement.lessonId == lesson?.lessonId) + 1}';
  }

  bool _moveNext() {
    if (_currentIteration + 1 < _questions.length) {
      _currentIteration++;
      return true;
    }

    return false;
  }

  _loadMyBundle(AssetBundleSpec bundleSpec) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    await Get.find<AssetCache>().loadBundle(bundleSpec);
    await Future.delayed(const Duration(milliseconds: 5000));

    setCompletedLoadingAnimation.value = true;
    update();

    await Future.delayed(const Duration(milliseconds: 2700));
    pagingController.isLoadingPage = false;
    startTimer(false);

    await Future.delayed(const Duration(milliseconds: 1000));
    isTimerHidden.value = false;
  }

  @override
  void onInit() {
    super.onInit();

    template = classroom.getCourseTemplate();
    if (lesson!.quizzes != null) {
      assetLoad = _loadMyBundle(lesson!.quizzes![0].quizBundle!);
    }

    animationController = SimpleAnimation(
      'Idle_1',
      autoplay: true,
      mix: 1,
    );
  }

  @override
  void onHidden() {}

  @override
  void onPaused() {
    _pauseQuiz();
    super.onPaused();
  }

  @override
  void onResumed() {
    if (!isPausedManually.value) {
      _playQuiz();
    }

    super.onResumed();
  }

  void qInitSound() {
    debugPrint((currentInstance as QBaseInstance).sound);
    _systemSounds!.playFileOnce(_assetCache!.findSound(
        template.urlForSound((currentInstance as QBaseInstance).sound)));
  }

  @override
  void onClose() {
    questionCount.close();
    cumulativeScore.close();
    wrongCount.close();
    totalCount.close();
    progress.close();
    isTrueAns.close();
    isPausedManually.close();
    setCompletedLoadingAnimation.close();
    isTimerHidden.close();
    isAnswered = true;
    stopQuiz = true;
    _systemSounds = null;

    animationController.dispose();
    stopTimer();

    super.onClose();
  }

  void manualPause() {
    countdownController.start();

    if (isPausedManually.value) {
      _playQuiz();
    } else {
      isPausedManually.value = true;
      _pauseQuiz();
    }
  }

  void manualPlay() {
    isPausedManually.value = false;
    countdownController.stop();
    countdownController.dispose();
    Navigator.of(Get.overlayContext!).pop();
    countdownController = CountdownController(
        duration: const Duration(minutes: 5),
        onEnd: () {
          Navigator.of(Get.overlayContext!).pop();
          closeQuiz();
          Get.back();
        });

    _playQuiz();
  }

  void _pauseQuiz() {
    if (_updateScoreData != null) {
      _updateScore();
      _advanceQuestion();
    }

    closeQuiz();
    timerTimePassed = DateTime.now().millisecondsSinceEpoch -
        startTime.millisecondsSinceEpoch;
    stopQuiz = true;
    stopTimer();
  }

  void _playQuiz() {
    isPausedManually.value = false;
    stopQuiz = false;
    startTimer(true,
        startDateTime: DateTime.now().subtract(Duration(
            seconds: int.parse(
                ((timerTimePassed % 60000) / 1000).toStringAsFixed(0)))));
  }

  /// Build the list of questions and randomize it
  ///
  _buildQuizFlow() {
    List<QuestionInstance> list = [];
    if (lesson?.quizzes?[0].sections != null) {
      lesson?.quizzes?[0].sections!.forEach(
        (section) {
          List<QuestionInstance> seclist = [];
          if (section.questions != null) {
            for (var question in section.questions!) {
              try {
                List<QuestionInstance> sublist = question.makeInstances();
                seclist.addAll(sublist);
              } catch (e) {
                if (kDebugMode) {
                  print(e);
                }
              }
            }
          }
          if (seclist.isNotEmpty) {
            if (seclist[0].typeId != '10') {
              seclist.shuffle();
            }
          }

          list.addAll(seclist);
        },
      );
    }

    _questions = List.from(list);

    if (_questions.isNotEmpty) {
      for (int index = 0; index < _questions.length; index++) {
        _questions[index].iteration = index;
      }
      int result = 0;
      for (var element in _questions) {
        result += element.points;
      }
      totalCount.value = result;

      questionCount.value = 0;
      questionTime = currentInstance!.timer;
    } else {
      showErrorMessage("No Questions");
      Future.delayed(const Duration(seconds: 1)).then((value) {
        Get.back();
      });
    }
  }

  /// Called when user exceeds time limit for question
  void submitTimeout() {
    switch (currentInstance?.typeId) {
      case '12':
        submitAnswer(Get.find<Question12Controller>().toSubmitValue);
        return;
      case '20':
        submitAnswer((currentInstance as Q20Instance).text.join());
        return;
      case '21':
        submitAnswer((currentInstance as Q21Instance).text.join(" "));
        return;
      case '22':
        submitAnswer((currentInstance as Q22Instance).text.join(" "));
        return;
      case '30':
        submitAnswer(Get.find<Question30Controller>().currentText.value);
        return;
      case '110':
        submitAnswer(Get.find<SolveContainerController>().answer.value.trim());
        return;
      case '130':
        if (currentInstance != null &&
            currentInstance?.runtimeType == QMathInstance) {
          final answer = (currentInstance as QMathInstance)
              .container
              ?.gridAnswers
              .value
              .toString();
          if (answer != null) {
            submitAnswer(answer);
            return;
          }
        }
        break;
    }

    isAnswered = true;

    int resultWrongScore = wrongCount.value;
    if (_systemSounds != null) _systemSounds!.playNegative();

    mistakes.add(Mistake(currentInstance!.questionId, "*timeout"));
    if (currentInstance?.typeId == '50') {
      resultWrongScore += currentInstance!.points;
    } else {
      resultWrongScore += 1;
    }

    _advanceQuestionWithDelay();
    _updateScoreWithDelay(resultWrongScore, cumulativeScore.value);
  }

  /// Called when user selects an answer.
  /// Answers are expressed as strings, typically, and
  /// compared with the "solution" field of the QuestionInstance
  Future<void> submitAnswer(String answer) async {
<<<<<<< HEAD

=======
>>>>>>> review
    if (isAnswered) {
      return;
    }

    isAnswered = true;
    await _systemSounds?.stopSound();

    int resultWrongScore = wrongCount.value;
    int resultCumulativeScore = cumulativeScore.value;

    if (currentInstance != null) {
      questionAnswers[
              currentInstance!.questionId + '-' + questionCount.toString()] =
          getQuestionScore(currentInstance!, answer);
    }

    questionCount++;

    stopTimer();

    if (currentInstance!.checkAnswer(answer)) {
      isTrueAns.value = true;
      if (_systemSounds != null) _systemSounds!.playPositive();

      /// handle correct answer:
      /// add to points, and go to next q
      if (currentInstance?.typeId == '50') {
        final wrongAnswersCount = int.parse(answer);
        resultCumulativeScore += (currentInstance!.points - wrongAnswersCount);
        resultWrongScore += wrongAnswersCount;
      } else {
        resultCumulativeScore += currentInstance!.points;
      }
      mistakes.add(Mistake(currentInstance!.questionId, answer));
    } else {
      isTrueAns.value = false;
      if (_systemSounds != null) _systemSounds!.playNegative();

      /// handle incorrect answer.
      /// Log in incorrect answers list.
      if (currentInstance?.typeId == '50') {
        resultWrongScore += currentInstance!.points;
      } else if (currentInstance?.typeId == '130') {
        if (currentInstance != null && currentInstance!.points > 0) {
          final wrongCount =
              (currentInstance as QMathInstance).checkAnswerCountWrong(answer);
          if (wrongCount != -1) {
            resultCumulativeScore +=
                max(0, currentInstance!.points - wrongCount);
            resultWrongScore += min(currentInstance!.points, wrongCount);
          } else {
            resultWrongScore += currentInstance!.points;
          }
        } else {
          resultWrongScore += currentInstance!.points;
        }
      } else {
        resultWrongScore += 1;
      }

      mistakes.add(Mistake(currentInstance!.questionId, answer));
    }

    _advanceQuestionWithDelay();
    _updateScoreWithDelay(resultWrongScore, resultCumulativeScore);
  }

  void _updateScoreWithDelay(int wrongScore, int cumulativeScore) {
    _updateScoreData = UpdateScoreData(
        wrongScore: wrongScore, cumulativeScore: cumulativeScore);
    Future.delayed(Duration(milliseconds: _updateScoreMilisecondsDelay), () {
      _updateScore();
    });
  }

  void _updateScore() {
    if (_updateScoreData != null) {
      wrongCount.value = _updateScoreData!.wrongScore;
      cumulativeScore.value = _updateScoreData!.cumulativeScore;
      _updateScoreData = null;
    }
  }

  /// Advance quiz to next question, or end quiz at the last question
  void _advanceQuestionWithDelay() {
    Future.delayed(const Duration(seconds: 3), () {
      _advanceQuestion();
    });
  }

  void _advanceQuestion() {
    if (stopQuiz == false) {
      // Don't show the correct answer.
      isTrueAns.value = true;

      /// Advance to next question
      if (_moveNext()) {
        questionTime = currentInstance!.timer;
        isAnswered = false;
        startTimer(false);
        update();
      } else {
        QuizReport report = QuizReport();
        report.score = cumulativeScore.value;
        report.meta = mistakes;

        var loginService = _studentCoursesRepository.postStudentProgress(
          classroomId: classroom.classroomId,
          lessonId: int.parse(lesson!.lessonId),
          score: cumulativeScore.value,
          data: json.encode(questionAnswers),
        );

        callDataService(
          loginService,
          onSuccess: _handlePostProgessSuccess,
          onError: (e) {
            if (e is BaseApiException) {
              showMessage(e.message);
            } else if (e is BaseException) {
              showMessage(e.message);
            }
            moveToKidsDashboard();
          },
        );
      }
    }
  }

  void _handlePostProgessSuccess(
      BaseResponse<StudentProgressResponse> response) async {
    final rewardsData = response.data.points.current;
    if (rewardsData != null) {
      final userReward = UserReward(
          studentId: response.data.userId,
          bzPoints: rewardsData.bz ?? 0,
          walletPoints: rewardsData.wallet ?? 0,
          lifetimePoints: rewardsData.lifetime ?? 0);

      _localDataSource.addUserReward(userReward);
      if (Get.isRegistered<KidsDashboardController>()) {
        Get.find<KidsDashboardController>().getStudentRawards();
      }
    }

    CourseDetailsController? controller;
    try {
      controller = Get.find<CourseDetailsController>();
<<<<<<< HEAD
    // ignore: empty_catches
=======
      // ignore: empty_catches
>>>>>>> review
    } catch (e) {}
    if (controller != null) {
      controller.fetchReports();
    }

    moveToKidsDashboard(progressResponse: response.data);
  }

  void moveToNextQuestion() {
    _moveNext();
    update();
  }

  /// Start the question timer
  void startTimer(bool? noInit, {DateTime? startDateTime}) {
    playedQuestionId = null;
    startTime = startDateTime ?? DateTime.now();

    timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      updateProgress();
    });
    if (noInit == true) {
      return;
    }
    update();
  }

  void stopTimer() {
    if (timer != null) {
      if (timer!.isActive) {
        timer!.cancel();
      }
    }
  }

  getQuestionScore(QuestionInstance currentInstance, String answer) {
    if (currentInstance is Q10Instance) {
      return "${currentInstance.solution}, $answer";
    } else if (currentInstance is Q11Instance) {
      return answer;
    } else if (currentInstance is Q12Instance) {
      return answer;
    } else if (currentInstance is Q13Instance) {
      return answer;
    } else if (currentInstance is Q20Instance) {
      return answer;
    } else if (currentInstance is Q21Instance) {
      return answer;
    } else if (currentInstance is Q22Instance) {
      return answer;
    } else if (currentInstance is Q30Instance) {
    } else if (currentInstance is Q40Instance) {
    } else if (currentInstance is Q50Instance) {
    } else if (currentInstance is Q51Instance) {
    } else if (currentInstance is Q60Instance) {
    } else if (currentInstance is Q70Instance) {
    } else if (currentInstance is Q100MathInstance) {
    } else if (currentInstance is Q110Instance) {
    } else {
      return answer;
    }

    return answer;
  }

  closeQuiz() {
    try {
      _systemSounds?.stopSoundAndRelease();
    } catch (e) {}
  }

  moveToKidsDashboard({
    StudentProgressResponse? progressResponse,
  }) {
    isAnswered = true;
    stopQuiz = true;

    if (progressResponse != null) {
      Navigator.pop(Get.context!);

      Get.toNamed(Routes.kidScoreScreen, arguments: {
        "classroom": classroom,
        "lesson": lesson,
        "unit": unit,
        "progress": progressResponse,
      });
    } else {
      Navigator.popUntil(
<<<<<<< HEAD
          Get.context!, ModalRoute.withName(Routes.kidsDashboard));
=======
          Get.context!, ModalRoute.withName(Routes.KidsDashboard));
>>>>>>> review
    }
  }

  void updateProgress() {
    int diff = DateTime.now().millisecondsSinceEpoch -
        startTime.millisecondsSinceEpoch;
    if (diff >= questionTime * 1000 &&
        questionTime > 0 &&
        currentInstance != null) {
      isTrueAns.value = false;
      questionCount++;

      stopTimer();

      if (!stopQuiz && !isAnswered) submitTimeout();
    } else {
      progress.value = diff / questionTime / 1000.0;
    }
  }
}
