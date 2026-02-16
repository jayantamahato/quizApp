import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'on_boarding_bindings.dart';
import 'view/splash_screen.dart';

class OnBoardingModule {
  static final String splashScreenRoute = '/';
  static Widget splashScreen() => SplashScreen();
  static Bindings splashScreenBindings() => OnBoardingBindings();
}
