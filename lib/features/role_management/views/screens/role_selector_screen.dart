import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagegen/core/common/widgets/primary_button.dart';
import 'package:imagegen/features/role_management/views/widgets/role_builder.dart';

import '../../../../core/common/widgets/app_text.dart';
import '../../../../utils/utils.dart';
import '../../controllers/role_management_controller.dart';

class RoleSelectorScreen extends StatelessWidget {
  final RoleManagementController roleManagementController = Get.find();
  RoleSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Utils.screenHeight(context: context),
        width: Utils.screenWidth(context: context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText(
                text: 'TriviaX',
                size: FontSize.XXXL,
                weight: FontWeightOption.bold,
              ),
              Text(
                'Please select the mode you want to play in',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w200),
              ),
              Utils.space(context: context, height: 80),

              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RoleBuilderCard(
                      isSelected:
                          roleManagementController.selectedRole.value ==
                          'Admin',
                      name: "Admin",
                      icon: Icons.admin_panel_settings_rounded,
                    ),
                    RoleBuilderCard(
                      isSelected:
                          roleManagementController.selectedRole.value == 'User',
                      name: "User",
                      icon: Icons.person_rounded,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: PrimaryButton(title: 'Continue', onPressed: () {}),
      ),
    );
  }
}
