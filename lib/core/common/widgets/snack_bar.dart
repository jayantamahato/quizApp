import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import 'app_text.dart';

Future<void> showSnackBar({
  required BuildContext context,
  required String message,
  Duration? duration,
  bool? showCloseIcon,
  Type? type,
}) async {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: type == Type.error
          ? AppColors.error
          : type == Type.success
          ? AppColors.success
          : type == Type.warning
          ? AppColors.warning
          : AppColors.primary,
      content: AppText(text: message, color: AppColors.white),
      duration: duration ?? Duration(seconds: 3),
      showCloseIcon: showCloseIcon,
    ),
  );
}

enum Type { error, success, warning }
