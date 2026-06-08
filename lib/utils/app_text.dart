import 'package:flutter/material.dart';

enum AppLang { bm, en }

class AppText {
  static final ValueNotifier<AppLang> language = ValueNotifier(AppLang.bm);

  static bool get isBM => language.value == AppLang.bm;

  static void toggleLanguage() {
    language.value = isBM ? AppLang.en : AppLang.bm;
  }

  static String get currentLabel {
    return isBM ? 'BM' : 'EN';
  }

  static String t(String bm, String en) {
    return isBM ? bm : en;
  }
}