/// templatedata.dart
///
/// Object representation of the course template data.
/// This is used to construct live quiz data.
library;

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/answer_status.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_meta.dart';
import 'package:screen_layout/screen_layout.dart';

class CourseTemplate {
  String courseId;
  String courseName;
  String courseDescription;
  String courseImage;
  String urlbaseMain;
  String urlbaseFallback;
  String soundPath;
  String svgPath;
  String imgPath;
  String moviePath;
  String rivePath;

  late AssetBundleSpec courseBundle;

  List<Unit> courseUnits = [];

  String urlForMovie(String movName) =>
      "https://$urlbaseMain/movies/$moviePath/$movName";
  String urlForSound(String sndName) =>
      "https://$urlbaseMain/$soundPath/$sndName";
  String urlForImage(String imgName) =>
      "https://$urlbaseMain/images/$imgPath/$imgName";
  String urlForImageWithPath(String imgName, String imagePath) =>
      "https://$urlbaseMain/images/$imagePath/$imgName";
  String urlForRive(String riveName) =>
      "https://$urlbaseMain/$rivePath/$riveName";

  CourseTemplate.fromJson(json)
      : courseId = (json['course_id']).toString(),
        courseName = (json['name']).toString(),
        courseDescription = (json['description']).toString(),
        courseImage = (json['course_image']).toString(),
        urlbaseMain = (json['content_URL_Main']).toString(),
        urlbaseFallback = (json['content_URL_Fallback']).toString(),
        soundPath = (json['sounds Folder']).toString(),
        svgPath = (json['svg Folder']).toString(),
        imgPath = getNearestImageSize(100.h).toString(),
        rivePath = (json['animation Folder']).toString(),
        moviePath = "${json['movies'].last}" {
    courseBundle = AssetBundleSpec(
      imageConvert: urlForImage,
      soundConvert: urlForSound,
      movieConvert: urlForMovie,
      riveConvert: urlForRive,
    );
    courseUnits = json['units']
        .map((item) => Unit.fromJson(item, this))
        .toList()
        .cast<Unit>();
    for (var unit in courseUnits) {
      courseBundle.addImage(unit.unitImage!);
      for (var lesson in unit.lessons) {
        courseBundle.addImage(lesson.lessonImage);
      }
    }
  }

  Map<String, dynamic> toJson() => {};
}

class Unit {
  String unitId;
  String unitName;
  String? unitImage;
  String unitDescription;

  List<Lesson> lessons = [];

  Unit.fromJson(Map<String, dynamic> json, CourseTemplate template)
      : unitId = json['unit_id'],
        unitName = json['name'],
        unitImage = json['image'],
        unitDescription = json['description'],
        lessons = json['lessons']
            .map((item) => Lesson.fromJson(item, template))
            .toList()
            .cast<Lesson>();
}

class Lesson {
  String lessonId;
  String lessonCode;
  String lessonName;
  String lessonImage;
  String lessonDescription;
  Presentation? presentation;
  List<QuizTemplate>? quizzes;

  Lesson.fromJson(json, CourseTemplate template)
      : lessonId = json['lesson_id'],
        lessonCode = json['lesson_code'],
        lessonName = json['name'],
        lessonImage = json['image'],
        lessonDescription = json['description'] {
    if (json['presentations'] is List) {
      /// If it's a list, it's empty?
    } else {
<<<<<<< HEAD
      presentation = Presentation.fromJson(json['presentations'], template);
=======
      presentation =
          Presentation.fromJson(json['presentations'], template);
>>>>>>> review
    }
    quizzes = json['quizzes']
        .map((item) => QuizTemplate.fromJson(item, template))
        .toList()
        .cast<QuizTemplate>();
  }
}

class Presentation {
  String presentationName;
  String presentationFile;

  Presentation.fromJson(json, CourseTemplate template)
      : presentationFile = json['name_code'],
        presentationName = json['nice_name'];
}

class QuizTemplate {
  String totalWeight;
  String passWeight;
  List<Section>? sections;

  AssetBundleSpec? quizBundle;

  QuizTemplate.fromJson(json, CourseTemplate template)
      : totalWeight = json['total_weight'],
        passWeight = json['pass_weight'] {
    var bundleSpec = AssetBundleSpec(
      imageConvert: template.urlForImage,
      soundConvert: template.urlForSound,
      riveConvert: template.urlForRive,
    );
    sections = json['sections']
        .map((item) => Section.fromJson(item, bundleSpec))
        .toList()
        .cast<Section>();
    quizBundle = bundleSpec;
  }
}

class Section {
  String quizSectionId;
  String questionPoints;
  String description;
  List<Question>? questions;

  Section.fromJson(json, bundleSpec)
      : quizSectionId = json['quiz_section_id'],
        questionPoints = json['qs_points'],
        description = json['meta_description'] {
    questions = json['questions']
        .map((item) => Question.fromJson(item, bundleSpec))
        .toList()
        .cast<Question>();
  }
}

/// Question represents the question template.  The template is used to
/// create one or many questions as presented to the user, depending on the type.
class Question {
  String questionId;
  String typeId;
  String name;
  String description;
  String? keyboard;
  QuestionMeta? questionMeta;
  int iterations;
  int points;
  int timer;

  Question.fromJson(json, bundleSpec)
      : questionId = json['question_id'],
        typeId = json['question_type_id'],
        name = json['name'],
        description = json['description'],
        iterations = json['iterations'] != null && json['iterations'] != ""
            ? int.parse(json['iterations'])
            : 0,
        points = json['points_each'] != null && json['points_each'] != ""
            ? int.parse(json['points_each'])
            : 0,
        timer = json['timer'] != null && json['timer'] != ""
            ? int.parse(json['timer'])
            : 0 {
    keyboard = json['keyboard'];
    questionMeta = QuestionMeta(this, json['question_meta'], bundleSpec);
  }

  List<QuestionInstance> makeInstances() {
    final result = questionMeta!.makeInstances();
    for (var item in result) {
      item.keyboard = keyboard;
    }
    return result;
  }
}
