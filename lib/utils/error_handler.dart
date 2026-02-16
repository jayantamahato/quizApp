import 'dart:developer';

import 'package:flutter/material.dart';

import '../core/app_result/error.dart';
import '../core/common/widgets/alert_box.dart';
import '../core/common/widgets/app_text.dart';
import '../core/common/widgets/bottom_sheet.dart';
import '../core/common/widgets/snack_bar.dart';
import '../core/constants/app_constant.dart';

class ErrorHandler {
  static void handleError(
    AppError? error, {
    WidgetType? widgetType,
    required BuildContext context,
  }) {
    if (AppConstant.apiEnvironment == 'development') {
      log("******************************************************************");
      log("Error Title: ${error?.title}\n");
      log("Error Message: ${error?.message}\n");
      log("Error Type: ${error?.errorType}\n");
      log("******************************************************************");

      if (error == ErrorType.model) {
        log("Model Error: Please check the model parsing logic.\n");
        showSnackBar(
          context: context,
          message: AppConstant.apiEnvironment == 'development'
              ? error?.message ?? 'Unknown Error'
              : 'Unknown Error',
          type: Type.error,
        );
      }

      switch (widgetType) {
        case WidgetType.snackbar:
          showSnackBar(
            context: context,
            message: error?.message ?? 'Unknown Error',
            type: Type.error,
          );
        case WidgetType.bottomSheet:
          showAppSheet(
            context: context,
            content: AppText(text: error?.message, size: FontSize.S),
            title: error?.title ?? 'Error',
          );
        case WidgetType.dialog:
          showAlertBox(
            context: context,
            header: error?.title ?? 'Error',
            desc: error?.message ?? 'Unknown Error',
          );
        case WidgetType.screen:
          // Implement screen level error handling if needed
          break;
        default:
          // Default error handling
          showSnackBar(
            context: context,
            message: error?.message ?? 'Unknown Error',
            type: Type.error,
          );
      }
    }
  }
}

enum WidgetType { snackbar, bottomSheet, dialog, screen }
