import 'package:flutter/material.dart';

class UiHelper {
  SizedBox spacer({double? height, double? width}) =>
      SizedBox(height: height, width: width);
  EdgeInsets padding({required double top, bottom, left, right}) =>
      EdgeInsets.only(top: top, bottom: bottom, left: left, right: right);
  
}
