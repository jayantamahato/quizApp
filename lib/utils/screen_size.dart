import 'package:flutter/material.dart';

class ScreenSize {
  final BuildContext context;
  ScreenSize(this.context);

  double width() => MediaQuery.of(context).size.width;
  double height() => MediaQuery.of(context).size.height;

  double widthPercentage(double percentage) => width() * percentage / 100;
  double heightPercentage(double percentage) => height() * percentage / 100;
}
