import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagegen/core/theme/colors.dart';
import 'package:imagegen/utils/utils.dart';

import '../../controllers/role_management_controller.dart';

class RoleBuilderCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool isSelected;

  RoleBuilderCard({
    super.key,
    required this.name,
    required this.icon,
    required this.isSelected,
  });

  final RoleManagementController roleManagementController = Get.find();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        roleManagementController.selectRole(name);
      },
      child: Container(
        height: Utils.heightPercentage(context: context, percentage: 20),
        width: Utils.widthPercentage(context: context, percentage: 40),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.gray.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Icon(icon, size: 50), Text(name)],
        ),
      ),
    );
  }
}
