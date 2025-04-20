/// This file is to support language translations
library;

import 'dart:ui';

import 'package:bzabcflutter/lang/lang_ar_sa.dart';
import 'package:bzabcflutter/lang/lang_en_us.dart';
import 'package:bzabcflutter/lang/lang_es_ar.dart';
import 'package:bzabcflutter/lang/lang_fr_fr.dart';
import 'package:bzabcflutter/lang/lang_hi_in.dart';
import 'package:bzabcflutter/lang/lang_ko_kr.dart';
import 'package:bzabcflutter/lang/lang_pt_pt.dart';
import 'package:bzabcflutter/lang/lang_zh_hans.dart';
import 'package:bzabcflutter/lang/lang_zh_hant.dart';
import 'package:get/get.dart';

class BzTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
<<<<<<< HEAD
        'en_US': enUS,
        'hi_IN': hiIN,
        'ar_SA': arSA,
        'zh_Hans_CN': zhHansCN,
        'es_AR': esAR,
        'fr_FR': frFR,
        'ko_KP': koKP,
        'pt_PT': ptPT,
        'zh_CN': zhCN,
=======
        'en_US': en_US,
        'hi_IN': hi_IN,
        'ar_SA': ar_SA,
        'zh_hans': zh_hans,
        'es_AR': es_AR,
        'fr_FR': fr_FR,
        'ko_KR': ko_KR,
        'pt_PT': pt_PT,
        'zh_hant': zh_hant,
>>>>>>> review
      };
}

class TranslationHelpers {
  final List locale = [
    {'name': 'ENGLISH', 'locale': const Locale('en', 'US')},
    {'name': 'العربية', 'locale': const Locale('ar', 'SA')},
    {'name': 'हिंदी', 'locale': const Locale('hi', 'IN')},
    {'name': 'Español', 'locale': const Locale('es', 'AR')},
    {'name': 'Français', 'locale': const Locale('fr', 'FR')},
    {'name': 'Portugues', 'locale': const Locale('pt', 'PT')},
    {'name': '한국어', 'locale': const Locale('ko', 'KR')},
    {'name': '汉语', 'locale': const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')},
    {'name': '漢語', 'locale': const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')},

  ];

  updateLanguage(Locale locale) {
    Get.back();
    Get.updateLocale(locale);
  }
}
