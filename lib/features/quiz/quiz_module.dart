import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'quiz_binding.dart';
import 'views/screens/custom_quize_builder_screen.dart';

class QuizModule {
  static String customQuizBuiderPath = '/custom-quiz-builder-screen';
  static Bindings quizBinding() => QuizBinding();
  static Widget customQuizBuilderScreen() => const CustomQuizeBuilderScreen();
}
