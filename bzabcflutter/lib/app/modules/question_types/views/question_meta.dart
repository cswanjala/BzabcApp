import 'dart:math';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_51.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_60.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_70.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_math.dart';
import 'package:mate/mate.dart';
import 'question_instance.dart';
import 'question_100.dart';
import 'questiontypes.dart';

/// Note for new developer: This file is where question type specific handling
/// is performed.  The data format of each question is read into a "meta" object,
/// which in turn is responsible for creating question instances.  Some question
/// types require some internal randomization at this step.

class QuestionMeta {
  late String typeId;
  late QTypeMeta meta;
  late Question question;

  static Map<String, dynamic> metaMap = {
    "10": (jsonData, bundleSpec, question) =>
        Q10Meta.fromJson(jsonData, bundleSpec, question),
    "11": (jsonData, bundleSpec, question) =>
        Q11Meta.fromJson(jsonData, bundleSpec, question),
    "12": (jsonData, bundleSpec, question) =>
        Q12Meta.fromJson(jsonData, bundleSpec, question),
    "13": (jsonData, bundleSpec, question) =>
        Q13Meta.fromJson(jsonData, bundleSpec, question),
    "50": (jsonData, bundleSpec, question) =>
        Q50Meta.fromJson(jsonData, bundleSpec, question),
    // "51": (jsonData, bundleSpec, question) =>
    //     Q51Meta.fromJson(jsonData, bundleSpec, question),
    // "60": (jsonData, bundleSpec, question) =>
    //     Q60Meta.fromJson(jsonData, bundleSpec, question),
    // "70": (jsonData, bundleSpec, question) =>
    //     Q70Meta.fromJson(jsonData, bundleSpec, question),
    "20": (jsonData, bundleSpec, question) =>
        Q20Meta.fromJson(jsonData, bundleSpec, question),
    "21": (jsonData, bundleSpec, question) =>
        Q21Meta.fromJson(jsonData, bundleSpec, question),
    "22": (jsonData, bundleSpec, question) =>
        Q22Meta.fromJson(jsonData, bundleSpec, question),
    "30": (jsonData, bundleSpec, question) =>
        Q30Meta.fromJson(jsonData, bundleSpec, question),
    "40": (jsonData, bundleSpec, question) =>
        Q40Meta.fromJson(jsonData, bundleSpec, question),
    "100": (jsonData, bundleSpec, question) =>
        Q100MathMeta.fromJson("100", jsonData, bundleSpec, question),
    "110": (jsonData, bundleSpec, question) =>
        QMathMeta.fromJson("110", jsonData, bundleSpec, question),
    "120": (jsonData, bundleSpec, question) =>
        QMathMeta.fromJson("120", jsonData, bundleSpec, question),
    "130": (jsonData, bundleSpec, question) =>
        QMathMeta.fromJson("130", jsonData, bundleSpec, question),
  };

  QuestionMeta(this.question, jsonData, bundleSpec) {
    typeId = question.typeId;
    if (metaMap.containsKey(typeId)) {
      meta = metaMap[typeId](jsonData, bundleSpec, question);
    } else {
      meta = QDummyMeta(question);
    }
  }

  /// Create the question instances from this Metadata
  List<QuestionInstance> makeInstances() {
    return meta.makeInstances();
  }
}

abstract class QTypeMeta {
  Question question;
  Random rand = Random();

  QTypeMeta(this.question);

  List<QuestionInstance> makeInstances();
}

class QDummyMeta extends QTypeMeta {
  late String dummy;

  QDummyMeta(super.q);

  @override
  List<QuestionInstance> makeInstances() {
    return [];
  }
}

class Q10Meta extends QTypeMeta {
  List<Q10Item> items = [];

  static const maxImagesOnScreenCount = 4;

  Q10Meta.fromJson(jsonData, bundleSpec, Question q) : super(q) {
    jsonData.keys.forEach(
      (key) {
        final jsonitem = jsonData[key];

        for (int i = 0; i < jsonitem.length; i++) {
          Q10Item qitem = Q10Item.fromJson(jsonitem[i]);
          qitem.key = key;
          handleFileType(qitem.image, bundleSpec);
          bundleSpec.addSound(qitem.sound);
          items.add(qitem);
        }
      },
    );

    items.shuffle();
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int index = 0; index < question.iterations; index++) {
      Q10Instance inst =
          Q10Instance(question.questionId, question.points, question.timer);
      inst.iteration = index;
      final currentItem = items[index % items.length];

      inst.sound = currentItem.sound;

      List<Q10Item> others = [];

      others = items
          .where(
              (e) => e.image != currentItem.image && e.key != currentItem.key)
          .toList();

      List<Q10Item> randomChoose = [];

      while (randomChoose.length < maxImagesOnScreenCount - 1) {
        if (others.isEmpty) {
          break;
        }

        int randomIndex = Random().nextInt(others.length);
        final randomItem = others.removeAt(randomIndex);

        if (randomChoose.indexWhere((e) => e.key == randomItem.key) == -1) {
          randomChoose.add(randomItem);
        }
      }

      inst.images = [currentItem.image ?? ''];
      inst.images.addAll(randomChoose.map((e) => e.image ?? ''));
      inst.answers = [currentItem.answer ?? ''];
      inst.answers.addAll(randomChoose.map((e) => e.answer ?? ''));
      inst.indexes = List<int>.generate(inst.images.length, (j) => j).toList();
      inst.solution = 0;

      var randSeed = rand.nextInt(2 ^ 32);
      inst.images.shuffle(Random(randSeed));
      inst.answers.shuffle(Random(randSeed));
      inst.indexes.shuffle(Random(randSeed));
      list.add(inst);
    }
    return list;
  }
}

class Q10Item {
  String label;
  String? answer;
  String? image;
  String sound;
  String key = '';

  Q10Item.fromJson(json)
      : label = json['label'],
        answer = json['hidden_answer'],
        image = json['image'],
        sound = json['sound'];
}

class Q11Meta extends QTypeMeta {
  late String image;
  late String answer;
  late String sound;
  late List<String> incorrectAnswers;

  Q11Meta.fromJson(jsonData, AssetBundleSpec bundleSpec, Question q)
      : super(q) {
    image = handleFileType(jsonData['question']['image'], bundleSpec);
    answer = jsonData['correctAnswer']['label'];
    sound = jsonData['question']['sound'];
    bundleSpec.addSound(sound);
    incorrectAnswers = jsonData['incorrectAnswers']
        .map((s) => s.toString())
        .toList()
        .cast<String>();
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q11Instance inst =
          Q11Instance(question.questionId, question.points, question.timer);

      inst.sound = sound;
      inst.solution = answer;
      inst.answers = [];
      inst.answers.addAll(incorrectAnswers);
      inst.answers.add(answer);
      inst.image = image;
      //inst.description = this.description;

      inst.indexes =
          List<String>.generate(inst.answers.length, (j) => j.toString())
              .toList();

      inst.answers.shuffle();
      list.add(inst);
    }

    return list;
  }
}

class Q12Meta extends QTypeMeta {
  late String image;
  late String correctAnswer;
  late String label;
  late String sound;
  late List<String> incorrectAnswers;

  Q12Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    image = handleFileType(json['question']['image'], bundleSpec);
    correctAnswer = json['correctAnswer'];
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);
    label = json['question']['label'];
    incorrectAnswers = json['incorrectAnswers']
        .map((s) => s.toString())
        .toList()
        .cast<String>();
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q12Instance inst =
          Q12Instance(question.questionId, question.points, question.timer);

      inst.label = label;
      inst.image = image;
      inst.solution = correctAnswer;
      inst.sound = sound;
      inst.answers = [];
      inst.answers.addAll(incorrectAnswers);
      inst.answers.add(correctAnswer);
      inst.answers.shuffle();

      list.add(inst);
    }

    return list;
  }
}

class Q13Meta extends QTypeMeta {
  late String image;
  late String sound;
  late String correctImage;
  late String correctAnswer;
  late List<String> incorrectImages;
  late List<String> incorrectAnswers;

  Q13Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    image = handleFileType(json['question']['image'], bundleSpec);
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);
    correctImage =
        handleFileType(json['correctAnswer']['image'], bundleSpec);
    correctAnswer = json['correctAnswer']['label'];
    incorrectImages = json['incorrectAnswers']
        .map((item) => item['image'].toString())
        .toList()
        .cast<String>();
    for (var element in incorrectImages) {
      handleFileType(element, bundleSpec);
    }
    incorrectAnswers = json['incorrectAnswers']
        .map((item) => item['label'].toString())
        .toList()
        .cast<String>();
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q13Instance inst =
          Q13Instance(question.questionId, question.points, question.timer);

      var randSeed = rand.nextInt(2 ^ 32);

      inst.sound = sound;
      inst.image = image;
      inst.solution = correctAnswer;
      inst.answerImages = [correctImage];
      for (var image in incorrectImages) {
        inst.answerImages.add(image);
      }
      inst.answerLabels = [correctAnswer];
      for (var answer in incorrectAnswers) {
        inst.answerLabels.add(answer);
      }
      inst.answerImages.shuffle(Random(randSeed));
      inst.answerLabels.shuffle(Random(randSeed));

      list.add(inst);
    }

    return list;
  }
}

class Q50Meta extends QTypeMeta {
  List<Q50Item> items = [];

  Q50Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    json.values.forEach((jsonitem) {
      Q50Item qitem = Q50Item.fromJson(jsonitem[0]);
      handleFileType(qitem.image, bundleSpec);
      bundleSpec.addSound(qitem.sound);
      items.add(qitem);
    });
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q50Instance inst = Q50Instance(question.description, question.questionId,
          question.points, question.timer);

      inst.images = items.map((item) => item.image).toList();
      inst.images.shuffle();
      inst.labels = items.map((item) => item.label).toList();
      inst.labels.shuffle();
      inst.solutions = items;
      list.add(inst);
    }

    return list;
  }
}

class Q50Item {
  late String image;
  late String sound;
  late String label;

  Q50Item.fromJson(json)
      : label = json['label'],
        image = json['image'],
        sound = json['sound'];
}

class Q51Meta extends QTypeMeta {
  late String label;
  late String sound;
  late List<String> images;
  late List<String> answers;

  Q51Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    label = json['label'];
    sound = json['sound'];
    bundleSpec.addSound(sound);
    json['questions'].forEach((jsonitem) {
      images.add(jsonitem["image"]);

      bundleSpec.addImage(sound);
      answers.add(jsonitem["text_answer"]..replaceAll(' ', ''));
    });
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q51Instance inst =
          Q51Instance(question.questionId, question.points, question.timer);

      inst.solution = answers.join(" ");

      inst.sound = sound;
      inst.images = images;

      for (int j = 0; j < answers.length; j++) {
        inst.text.addAll(answers[j].split(''));
      }

      inst.text.shuffle();

      list.add(inst);
    }

    return list;
  }
}

class Q20Meta extends QTypeMeta {
  late String label;
  late String image;
  late String sound;
  late String answer;

  Q20Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    label = json['question']['label'];
    image = json['question']['image'];
    bundleSpec.addImage(image);
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);
    answer = json['text_answer'];
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q20Instance inst =
          Q20Instance(question.questionId, question.points, question.timer);

      inst.solution = answer;
      inst.image = image;
      inst.sound = sound;
      inst.text = answer.split('');
      inst.text.shuffle();

      list.add(inst);
    }

    return list;
  }
}

class Q21Meta extends QTypeMeta {
  late String label;
  late String image;
  late String sound;
  late String answer;

  Q21Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    label = json['question']['label'];
    image =
        image = handleFileType(json['question']['image'], bundleSpec);
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);
    answer = json['text_answer'];
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q21Instance inst =
          Q21Instance(question.questionId, question.points, question.timer);

      inst.solution = answer;
      inst.image = image;
      inst.sound = sound;
      inst.text = answer.split(' ');
      inst.text.shuffle();

      list.add(inst);
    }

    return list;
  }
}

class Q22Meta extends QTypeMeta {
  late String label;
  late String image;
  late String sound;
  late String answer;

  Q22Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    label = json['question']['label'];
    image = handleFileType(json['question']['image'], bundleSpec);
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);
    answer = json['text_answer'];
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q22Instance inst =
          Q22Instance(question.questionId, question.points, question.timer);

      inst.solution = answer;
      inst.image = image;
      inst.sound = sound;
      final mAnswer = answer.replaceAll('  ', '<fixed_space> ');
      List<String> splited = [];
      for (String item in mAnswer.split(' ')) {
        if (item.isNotEmpty) {
          splited.add(item.replaceAll('<fixed_space>', ' '));
        }
      }
      inst.text = splited;
      inst.text.shuffle();
      list.add(inst);
    }

    return list;
  }
}

class Q30Meta extends QTypeMeta {
  late String textAnswer;
  late List<String> omittedWords;
  late String image;
  late String sound;
  late String wordbank;
  late String riveImage;
  late String riveBank;

  Q30Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);

    image = handleFileType(json['question']['image'], bundleSpec);
    wordbank = handleFileType(json['question']['wordbank'], bundleSpec);

    textAnswer = json['text_answer'];
    omittedWords = json['omittedWords'].map<String>((words) {
      return words.toString();
    }).toList();
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q30Instance inst =
          Q30Instance(question.questionId, question.points, question.timer);
      inst.image = image;
      inst.wordbank = wordbank;
      inst.sound = sound;
      inst.ommitedWords = omittedWords;
      inst.solution = textAnswer;

      list.add(inst);
    }

    return list;
  }
}

String handleFileType(String? filePath, AssetBundleSpec bundleSpec) {
  if (filePath == null || filePath.length < 3) return "";
  var fileType = filePath.substring(filePath.length - 3);
  if (fileType == "riv") {
    bundleSpec.addRive(filePath);
    return filePath;
  } else {
    bundleSpec.addImage(filePath);
    return filePath;
  }
}

class Q40Meta extends QTypeMeta {
  late String image;
  late String dragWord;
  late String sound;
  late String correctAnswer;
  late String incorrectAnswer;

  Q40Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    image = handleFileType(json['question']['image'], bundleSpec);
    dragWord = json['question']['dragWord'];
    sound = json['question']['sound'];
    bundleSpec.addSound(sound);
    correctAnswer = json['correctAnswer'];
    incorrectAnswer = json['incorrectAnswer'];
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    var words = correctAnswer.split(' ');
    var newWords = [];
    for (var element in words) {
      if (element != "___") {
        newWords.add(element);
      } else {
        newWords.add(dragWord);
      }
    }

    for (int i = 0; i < question.iterations; i++) {
      Q40Instance inst =
          Q40Instance(question.questionId, question.points, question.timer);

      //inst.solution = newWords.join(' ');
      inst.solution = correctAnswer;
      inst.image = image;
      inst.sound = sound;
      inst.dragWord = dragWord;
      if (rand.nextInt(2) == 0) {
        inst.answerTop = incorrectAnswer;
        inst.answerBottom = correctAnswer;
      } else {
        inst.answerTop = correctAnswer;
        inst.answerBottom = incorrectAnswer;
      }

      list.add(inst);
    }

    return list;
  }
}

class Q60Meta extends QTypeMeta {
  late String label;
  late String image;
  late String sound;
  late String svg;

  Q60Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    label = json['label'];
    image = json['image'];
    bundleSpec.addImage(image);
    sound = json['sound'];
    bundleSpec.addSound(sound);
    svg = json['svg'];
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];

    for (int i = 0; i < question.iterations; i++) {
      Q60Instance inst =
          Q60Instance(question.questionId, question.points, question.timer);

      // inst.solution = answer;
      // inst.image = image;
      // inst.sound = sound;
      // print(answer);
      // inst.text = answer.split(' ');
      // inst.text.shuffle();
      // print(inst.text);

      list.add(inst);
    }

    return list;
  }
}

class Q70Meta extends QTypeMeta {
  late String label;
  late String image;
  late String sound;
  late String svg;

  late List<String> strokes;

  Q70Meta.fromJson(json, AssetBundleSpec bundleSpec, Question q) : super(q) {
    label = json['display'];
    image = json['image'];
    bundleSpec.addImage(image);
    sound = json['sound'];
    bundleSpec.addSound(sound);
    svg = json['svg'];
    // bundleSpec.addImage(this.svg);

    strokes = json['strokes'].map<String>((stroke) {
      // bundleSpec.addSound(stroke);
      return stroke.toString();
    }).toList();
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QuestionInstance> list = [];
    for (int i = 0; i < question.iterations; i++) {
      Q70Instance inst =
          Q70Instance(question.questionId, question.points, question.timer);

      inst.image = image;
      inst.sound = sound;
      inst.svg = svg;
      inst.label = label;
      inst.strokes = strokes;

      list.add(inst);
    }

    return list;
  }
}

/// Process the 'Math' Question Types
class QMathMeta extends QTypeMeta {
  final String typeId;
  late String image;
  late String sound;
  late String title;
  late String subtitle;
  late String text;
  late Map<String, String> expression = {};
  late List<dynamic> longExpression;
  late Map<String, dynamic> variations;
  late Map<String, String> firstValueRange;
  late Map<String, String> secondValueRange;
  late bool useOnlyNatural;
  late bool typingFromRight;
  late bool showCarryOvers;
  late bool useVerticalLayout;
  late bool omitedPosition;
  late Map<String, dynamic> grid = {};
  late int omitNumber;
  late List<dynamic> omitCells;

  // Evaluates math expressions.
  static Mate math = Mate();

  QMathMeta.fromJson(this.typeId, json, AssetBundleSpec bundleSpec, Question q)
      : super(q) {
    //
    image = handleFileType(json['image'], bundleSpec);
    sound = json['sound'];
    bundleSpec.addSound(sound);
    title = json['title'];
    subtitle = json['subtitle'];
    text = json['text'];
    Map<String, dynamic>? hash;
    if (json['expression'] is List) {
      longExpression = json['expression'];
    } else {
      Map<String, dynamic>? hash = json['expression'];
      if (hash == null) {
        expression = {};
      } else {
        expression = Map<String, String>.from(hash);
      }
    }
    hash = json['variations'];
    if (hash == null) {
      variations = {};
    } else {
      variations = _flattenMap(hash);
    }
    hash = json['firstValueRange'];
    if (hash == null) {
      firstValueRange = {};
    } else {
      firstValueRange = Map<String, String>.from(hash);
    }
    hash = json['secondValueRange'];
    if (hash == null) {
      secondValueRange = {};
    } else {
      secondValueRange = Map<String, String>.from(hash);
    }
    useOnlyNatural = json['useOnlyNatural'] == 1;
    typingFromRight = json['typingFromRight'] == 1;
    showCarryOvers = json['showCarryOvers'] == 1;
    useVerticalLayout = json['useVerticalLayout'] == 1;
    omitedPosition = json['omitedPosition'] == 1;
    hash = json['grid'];
    if (hash == null) {
      grid = {};
    } else {
      grid = hash.map((key, value) {
        if (value is Map) {
          return MapEntry(key, Map<String, dynamic>.from(value));
        } else {
          return MapEntry(key, value);
        }
      });
    }
    omitNumber = json['omitNumber'] ?? -1;
    final list = json['omitCells'];
    if (list == null) {
      omitCells = [];
    } else {
      omitCells = list;
    }
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<QMathInstance> list = [];
    if (expression.isNotEmpty) {
      list = _evalExpression();
    } else if (grid.isNotEmpty) {
      list = _makeGrid();
    } else if (longExpression.isNotEmpty) {
      list = [];
    }
    return list.map((e) => e.copyInstance()).toList();
  }

  /// Evaluate the expression
  List<QMathInstance> _evalExpression() {
    //
    List<QMathInstance> list = [];

    // An expression is required
    if (expression.isEmpty) {
      return list;
    }

    List<String?> firstValues;
    List<String?> secondValues;
    String? operator;
    String expr = '';

    // Generate the numbers based and range and iteration
    firstValues = _generateNumbers(expression['firstValue'], firstValueRange);
    firstValues.shuffle();

    secondValues =
        _generateNumbers(expression['secondValue'], secondValueRange);
    secondValues.shuffle();

    operator = expression['action'];

    // Determine the operator
    if (operator == null) {
      switch (typeId) {
        case '120':
          operator = '/';
          break;
        default:
          operator = '+';
      }
    }

    for (var fv in firstValues) {
      for (var sv in secondValues) {
        final inst = _createInstance();
        if (fv != null && sv != null) {
          inst.firstValue = fv;
          inst.secondValue = sv;
          inst.operator = operator;
          expr = '$fv $operator $sv';
          final result = math.calculate(expr);
          if (result != null &&
              (!useOnlyNatural || (result >= 0 && result.toInt() == result))) {
            inst.solution = result.toInt().toString();
            list.add(inst);
          }
        }
      }
    }

    if (list.isNotEmpty) {
      int iteration = question.iterations;
      list.shuffle();
      if (list.length < iteration) {
        List<QMathInstance> copyList = [...list];
        while (list.length < iteration) {
          list.addAll(copyList.getRange(
              0, min(copyList.length, iteration - list.length)));
        }
      } else if (list.length > iteration) {
        list.removeRange(iteration, list.length);
      }
    }

    return list;
  }

  List<QMathInstance> _makeGrid() {
    List<QMathInstance> list = [];

    // An expression is required
    if (grid.isEmpty) {
      return list;
    }

    QMathInstance? inst;

    inst = _createInstance();

    final dataGrid = grid['data'];

    late int start;
    late int step;

    if (dataGrid == null) {
      start = 0;
      step = 0;
    } else {
      if (grid['type'] != "autofill") {
        start = 0;
        step = 0;
      } else {
        start = dataGrid['start'] ?? 0;
        step = dataGrid['step'] ?? 0;
      }
    }

    int? rows = int.tryParse(grid['rows']);

    if (rows == null) {
      return list;
    }

    int? columns = int.tryParse(grid['columns']);

    if (columns == null) {
      return list;
    }

    inst.table =
        List.generate(rows, (i) => List.filled(columns, -1), growable: false);
    inst.omitCells =
        List.generate(rows, (i) => List.filled(columns, 0), growable: false);

    String? type = grid['type'];

    if (type == null) {
      return list;
    }

    int number;

    switch (type) {
      case 'autofill':
        number = start;
        for (int row = 0; row < rows; row++) {
          for (int column = 0; column < columns; column++) {
            inst.table[row][column] = number;
            number = number + step;
          }
        }
        break;
      case 'row-by-row':
        for (int row = 0; row < rows; row++) {
          start = dataGrid[row]['start'];
          step = dataGrid[row]['step'];
          number = start;
          for (int column = 0; column < columns; column++) {
            inst.table[row][column] = number;
            number = number + step;
          }
        }
        break;
      case 'full-grid':
        number = start;
        for (int row = 0; row < rows; row++) {
          for (int column = 0; column < columns; column++) {
            inst.table[row][column] = int.parse(dataGrid[row][column]);
          }
        }
        break;
      default:
        return list;
    }

    inst.solution = inst.table.toString();
    if (omitNumber > 0 && (inst.table.isNotEmpty || inst.table[0].isNotEmpty)) {
      final random = Random();
      List<int> rowIndexes = [];
      List<int> columnIndexes = [];

      for (int i = 0; i < question.iterations; i++) {
        final cInstanse = inst.copyInstance();
        for (int j = 0; j < omitNumber; j++) {
          if (rowIndexes.isEmpty) {
            rowIndexes =
                List.generate(cInstanse.table.length, (index) => index);
          }
          if (columnIndexes.isEmpty) {
            columnIndexes =
                List.generate(cInstanse.table[0].length, (index) => index);
          }
          final ri = random.nextInt(rowIndexes.length);
          final randomRow = rowIndexes.removeAt(ri);
          final ci = random.nextInt(columnIndexes.length);
          final randomCol = columnIndexes.removeAt(ci);
          cInstanse.omitCells[randomRow][randomCol] = 1;
        }

        list.add(cInstanse);
      }
    } else {
      for (int row = 0; row < omitCells.length; row++) {
        for (int column = 0; column < omitCells[0].length; column++) {
          inst.omitCells[row][column] = int.parse(omitCells[row][column]);
        }
      }
      for (int i = 0; i < question.iterations; i++) {
        list.add(inst.copyInstance());
      }
    }

    return list;
  }

  List<String?> _generateNumbers(String? value, Map<String, String>? range) {
    List<String?> numbers = [];

    if (value == null || value.isEmpty || range == null || range.isEmpty) {
      return numbers;
    }

    String? low = range['low'];

    if (low == null || low.isEmpty) {
      low = '';
    }

    String? high = range['high'];

    if (high == null || high.isEmpty) {
      high = '';
    }

    String? step = range['step'];

    if (step == null || step.isEmpty) {
      step = '';
    }

    int number = int.tryParse(value) ?? 0;
    int increment = max(1, int.tryParse(step) ?? 0);

    if (low.isEmpty) {
      low = number.toString();
    }
    if (high.isEmpty) {
      high = number.toString();
    }

    numbers = _increments(low, high, increment);
    return numbers;
  }

  List<String?> _increments(String low, String high, int increment) {
    //
    List<String?> numbers = [];

    int number = int.tryParse(low) ?? 0;

    int max = int.tryParse(high) ?? 0;

    do {
      numbers.add(number.toString());
      number += increment;
    } while (number <= max);

    return numbers;
  }

  QMathInstance _createInstance() {
    //
    final inst = QMathInstance(
      typeId,
      question.questionId,
      question.points,
      question.timer,
    );

    inst.image = image;
    inst.sound = sound;

    inst.title = title;
    inst.subtitle = subtitle;
    inst.text = text;
    return inst;
  }
}

class Q100MathMeta extends QTypeMeta {
  final String typeId;
  late String image;
  late String sound;
  late String title;
  late String subtitle;
  late String text;
  late List<String> longExpression;
  late Map<int, DigitVariation> variations;

  late bool useOnlyNatural;
  late bool typingFromRight;
  late bool showCarryOvers;
  late int? omitedPosition;

  // Evaluates math expressions.
  static Mate math = Mate();

  Q100MathMeta.fromJson(
      this.typeId, json, AssetBundleSpec bundleSpec, Question q)
      : super(q) {
    //
    image = handleFileType(json['image'], bundleSpec);
    sound = json['sound'];
    bundleSpec.addSound(sound);
    title = json['title'];
    subtitle = json['subtitle'];
    text = json['text'];

    longExpression =
        (json['expression'] as List).map((e) => e as String).toList();

    variations = DigitVariation.mapFromJson(json['variations']);
    useOnlyNatural = json['useOnlyNatural'] == 1;
    typingFromRight = json['typingFromRight'] == 1;
    showCarryOvers = json['showCarryOvers'] == 1;

    String? strOmitedPosition = json['omitedPosition'];
    if (strOmitedPosition != null) {
      omitedPosition = int.tryParse(strOmitedPosition);
    } else {
      omitedPosition = null;
    }
  }

  @override
  List<QuestionInstance> makeInstances() {
    List<Q100MathInstance> resultList = [];
    if (longExpression.isEmpty) {
      return resultList;
    }

    List<List<String>> tmpExpression = _collectVariations();

    if (useOnlyNatural) {
      tmpExpression.removeWhere((instance) => instance.last.contains('-'));
    }

    tmpExpression.shuffle();
    int iterations = question.iterations;

    if (tmpExpression.length < iterations) {
      while (tmpExpression.length < iterations) {
        List<List<String>> copyList = [...tmpExpression];
        copyList.shuffle();
        tmpExpression
            .addAll(copyList.getRange(0, iterations - copyList.length));
      }
    } else if (tmpExpression.length > iterations) {
      tmpExpression.removeRange(iterations, tmpExpression.length);
    }

    resultList = tmpExpression
        .map((e) => Q100MathInstance(
            typeId,
            e,
            omitedPosition != null ? omitedPosition! : e.length - 1,
            image,
            sound,
            title,
            subtitle,
            text,
            question.questionId,
            question.points,
            question.timer))
        .toList();

    return resultList;
  }

  DigitVariation _linkVariations() {
    final entries = variations.entries.toList();
    for (int i = 0; i < entries.length; i++) {
      entries[i].value.reset();
      if (i < entries.length - 1) {
        entries[i].value.next = entries[i + 1].value;
      }
    }
    return entries.first.value;
  }

  int _countVariations() {
    int result = 1;
    final entries = variations.entries.toList();
    for (var element in entries) {
      result *= element.value.stepsCount;
    }
    return result;
  }

  List<String> _applayVariations() {
    List<String> result = [];

    for (int i = 0; i < longExpression.length; i++) {
      final variation = variations[i];
      if (variation != null) {
        result.add(variation.currentValue.toString());
      } else {
        result.add(longExpression[i]);
      }
    }

    return result;
  }

  List<List<String>> _collectVariations() {
    List<List<String>> resultList = [];
    if (variations.isEmpty) {
      resultList.add(longExpression);
    } else {
      final DigitVariation root = _linkVariations();
      resultList.add(_applayVariations());
      final maxCount = _countVariations();
      for (int i = 0; i < maxCount - 1; i++) {
        root.incrementStep();
        resultList.add(_applayVariations());
      }
    }

    // calculate expression or remove variation
    for (int i = resultList.length - 1; i >= 0; i--) {
      String exp =
          resultList[i].join().replaceAll('=', '').replaceAll('÷', '/');

      double? result = math.calculate(exp);

      if (result != null) {
        for (int j = 0; j < resultList[i].length; j++) {
          if (resultList[i][j] == '*') {
            resultList[i][j] = '×';
          }
        }
        resultList[i].add(result.toInt().toString());
      } else {
        resultList.removeAt(i);
      }
    }

    return resultList;
  }
}

// Return nested Maps into only one Map
Map<String, dynamic> _flattenMap(Map<String, dynamic> input) {
  final output = <String, dynamic>{};
  input.forEach((key, value) {
    if (value is Map) {
      if (value is Map<String, dynamic>) {
        output.addAll(_flattenMap(value));
      }
    } else {
      output.addEntries([MapEntry(key, value)]);
    }
  });
  return output;
}

class DigitVariation {
  final int low;
  final int high;
  final int step;
  final int stepsCount;
  int currentValue;
  DigitVariation(this.low, this.high, this.step)
      : currentValue = low,
        stepsCount = (high - low) ~/ step + 1;

  DigitVariation? next;

  static Map<int, DigitVariation> mapFromJson(Map<String, dynamic> json) {
    Map<int, DigitVariation> result = {};
    if (json.isEmpty) return result;

    json.forEach((key, value) {
      final int? index = int.tryParse(key);
      final int? low = int.tryParse(value['range']['low']);
      final int? high = int.tryParse(value['range']['high']);
      final int? step = int.tryParse(value['step']);
      if (index != null && low != null && high != null && step != null) {
        result[index] = DigitVariation(low, high, step);
      }
    });

    return result;
  }

  void reset() {
    currentValue = low;
  }

  void incrementStep() {
    if (currentValue + step <= high) {
      currentValue += step;
    } else {
      currentValue = low;
      next?.incrementStep();
    }
  }

  List<int> listState() {
    List<int> result = [currentValue];

    DigitVariation? cNext = next;
    while (cNext != null) {
      result.add(cNext.currentValue);
      cNext = cNext.next;
    }
    return result;
  }
}
