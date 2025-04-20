import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/all_student_attempts_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_reports_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_details_response.dart';
import 'package:bzabcflutter/app/data/repository/reports_repository/reports_repository.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:get/get.dart';
import 'dart:convert';

import '../../question_types/views/question_meta.dart';

enum CourseUIStates {
  loading,
  error,
  ready,
}

enum DataLogUIStates {
  loading,
  error,
  ready,
}

enum CourseReportUIStates {
  loading,
  error,
  ready,
}

class LearnerDetailsController extends BaseController {
  int index = 0;

  var metadata = ''.obs;

  final StudentCoursesRepository _studentClassroomRepository =
      Get.find(tag: (StudentCoursesRepository).toString());

  final ReportsRepository _reportRepository =
      Get.find(tag: (ReportsRepository).toString());

  final StudentsRepository _studentReportsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final pagingController = PagingController();

  late Rx<CourseUIStates> courseUIState = CourseUIStates.loading.obs;

  late Rx<DataLogUIStates> dataLogUIState = DataLogUIStates.loading.obs;

  late Rx<CourseReportUIStates> courseReportUIState =
      CourseReportUIStates.loading.obs;

  var allDetailedData = [].obs;
  var myCoursesData = [].obs;
  var selectedClassroomId = 0.obs;

  RxBool dataLog = true.obs;
  var myCourseReportData = [].obs;
  var studentId = Get.arguments['id'];
  var studentName = Get.arguments['name'];
  var studentAvatar = Get.arguments['image'];
  var completedProgress = Get.arguments['completedProgress'] ?? 0;
  var inProgress = Get.arguments['inProgress'] ?? 0;
  var averageGrade = Get.arguments['averageGrade'] ?? 0;
  final bool isParentCreated = Get.arguments['isParentCreated'] ?? false;
  final String profileInfo = Get.arguments['profileInfo'] ?? '';

  @override
  void onInit() {
    super.onInit();
    index = 0;
    showBaseWidgets.value = false;
    getMyCourses();
  }

  @override
  void onReady() {
    super.onReady();
    index = 0;
  }

  @override
  void onClose() {
    allDetailedData.close();
    myCoursesData.close();
    dataLog.close();
    myCourseReportData.close();
    courseReportUIState.close();
    courseUIState.close();
    super.onClose();
  }

  @override
  void onHidden() {}

  void getMyCourses() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var studentService =
        _studentReportsRepository.getStudentReportsById(studentId);

    callDataService(
      studentService,
      onSuccess: _handleCoursesFetch,
      onError: (e) {
        courseUIState.value = CourseUIStates.error;
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    getStudentDetailedData();
    pagingController.isLoadingPage = false;
  }

  void _handleCoursesFetch(
      BaseResponse<StudentReportsDataResponse> response) async {
    for (var element in response.data.data) {
      myCoursesData.add(element);
    }

    courseUIState.value = CourseUIStates.ready;

    return;
  }

  void getMyCourseReport(int classroomId) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    courseReportUIState.value = CourseReportUIStates.loading;
    dataLog.value = false;

    var studentService = _studentReportsRepository
        .getCurrentStudentReportDetails(studentId, classroomId);

    callDataService(
      studentService,
      onSuccess: _handleCourseReportsFetch,
      onError: (e) {
        courseReportUIState.value = CourseReportUIStates.error;

        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    selectedClassroomId.value = classroomId;

    pagingController.isLoadingPage = false;
  }

  void _handleCourseReportsFetch(
      BaseResponse<StudentReportsDetailsResponse> response) async {
    await response.data.setCourseTemplate(await _studentClassroomRepository
        .getClassroomTemplateFromCache(url: response.data.courseTemplate));

    courseReportUIState.value = CourseReportUIStates.ready;

    if (myCourseReportData.isNotEmpty) {
      myCourseReportData[0] = response.data;
    } else {
      myCourseReportData.add(response.data);
    }
  }

  void getStudentDetailedData() {
    dataLogUIState.value = DataLogUIStates.loading;
    var studentDataService =
        _reportRepository.getAllAttemptsByStudentsId(id: studentId, page: 1);

    callDataService(
      studentDataService,
      onSuccess: _handleStudentsDataFetch,
      onError: (e) {
        dataLogUIState.value = DataLogUIStates.error;

        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
  }

  void _handleStudentsDataFetch(
      BaseResponse<AllStudentAttempts> response) async {
    for (var element in response.data.data) {
      allDetailedData.add(element);
    }

    dataLogUIState.value = DataLogUIStates.ready;
  }

  List<Map<String, String>> getMetadataForUnitAndLesson(
      int unitId, int lessonId, var quizSections) {
    List<Map<String, String>> comments = [];
    for (var attempt in allDetailedData) {
      String metaDatajsonString = attempt.metadata;
      var metaDataJsonObject = jsonDecode(metaDatajsonString);
      if (attempt.unitId == unitId && attempt.lessonId == lessonId) {
        for (int i = 0; i < quizSections.length; i++) {
          for (int j = 0; j < quizSections[i].questions!.length; j++) {
            QTypeMeta comment = quizSections[i].questions![j].questionMeta.meta;
            if (comment is Q11Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;

                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.answer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q10Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  List<int> answerList = student_answer
                      .split(",")
                      .map((string) => int.parse(string))
                      .toList();
                  String question_name =
                      quizSections[i].questions![j].description;

                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.items[answerList[0]].label,
                    "Student's Answer": comment.items[answerList[1]].label
                  });
                }
              }
            } else if (comment is Q12Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;
                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.correctAnswer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q13Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;

                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.correctAnswer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q20Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;
                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.answer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q21Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;
                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.answer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q22Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;
                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.answer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q30Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;
                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.textAnswer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q40Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  String question_name =
                      quizSections[i].questions![j].description;

                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.correctAnswer,
                    "Student's Answer": student_answer
                  });
                }
              }
            } else if (comment is Q50Meta) {
              String question_id = comment.question.questionId;
              for (int instance_count = 0;
                  instance_count < metaDataJsonObject.length;
                  instance_count++) {
                String key = "$question_id-$instance_count";
                if (metaDataJsonObject.containsKey(key)) {
                  String student_answer = metaDataJsonObject[key];
                  List<int> answerList = student_answer
                      .split(",")
                      .map((string) => int.parse(string))
                      .toList();
                  String question_name =
                      quizSections[i].questions![j].description;
                  comments.add({
                    "Question": question_name,
                    "Correct Answer": comment.items[answerList[0]].label,
                    "Student's Answer": comment.items[answerList[1]].label
                  });
                }
              }
            } else if (comment is QMathMeta) {
              String question_id = comment.question.questionId;
              String question_name = comment.question.name;

              // Retrieve student's answer from metaDataJsonObject
              String student_answer =
                  metaDataJsonObject[question_id] ?? "No answer provided";

              comments.add({
                "Question": question_name,
                "Correct Answer": comment.text,
                "Student's Answer": student_answer
              });
            } else {
              comments.add({
                "Question": "",
                "Correct Answer": "",
                "Student's Answer": ""
              });
            }
          }
        }
      }
    }
    return comments;
  }
}
