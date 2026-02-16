import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import 'app_text.dart';

Future<void> showAlertBox({
  required BuildContext context,
  required String header,
  VoidCallback? onDone,
  required String desc,
}) {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      alignment: .center,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(32),
      ),
      title: AppText(text: header, size: FontSize.L),
      content: AppText(text: desc, size: FontSize.S),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: AppText(text: 'Cancel', color: AppColors.gray),
        ),
        onDone != null
            ? TextButton(
                onPressed: onDone,
                child: AppText(text: 'Okay', color: AppColors.primary),
              )
            : SizedBox(),
      ],
    ),
  );
}
