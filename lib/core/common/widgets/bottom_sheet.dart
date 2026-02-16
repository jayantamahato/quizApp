import 'package:flutter/material.dart';

import '../../../utils/utils.dart';
import '../../theme/colors.dart';
import 'app_text.dart';

Future<void> showAppSheet({
  required BuildContext context,
  required Widget content,
  required String title,
}) async {
  return await showModalBottomSheet(
    context: context,
    builder: (context) => SizedBox(
      width: Utils.screenWidth(context: context),
      child: Column(
        children: [
          Utils.space(context: context, height: 16),
          Padding(
            padding: Utils.padding(context: context, left: 16, right: 16),

            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                SizedBox(width: 10),
                AppText(text: title, size: FontSize.L),
                InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.gray.withValues(alpha: 0.2),
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: Utils.isDark(context: context)
                          ? AppColors.white
                          : AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Utils.space(context: context, height: 12),

          Divider(thickness: 0.5, color: AppColors.gray.withValues(alpha: 0.2)),
          Utils.space(context: context, height: 12),

          Padding(
            padding: Utils.padding(context: context, left: 16, right: 16),
            child: content,
          ),
        ],
      ),
    ),
  );
}
