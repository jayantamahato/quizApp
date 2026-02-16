import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import 'app_text.dart';

class PrimaryButton extends StatelessWidget {
  final String? title;
  final VoidCallback? onPressed;
  final bool? isLoading;

  const PrimaryButton({super.key, this.title, this.onPressed, this.isLoading});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: _style,
      onPressed: isLoading ?? false ? null : onPressed,
      child: isLoading ?? false
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator.adaptive(
                backgroundColor: AppColors.white,
                strokeWidth: 2,
              ),
            )
          : AppText(text: title ?? 'Submit', color: AppColors.white),
    );
  }
}

ButtonStyle _style = ButtonStyle(
  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
  foregroundColor: WidgetStatePropertyAll(AppColors.white),
  surfaceTintColor: WidgetStatePropertyAll(AppColors.white),
  shape: WidgetStatePropertyAll(
    ContinuousRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
  ),
);
