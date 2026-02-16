import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/app_result/result.dart';
import '../../../../core/common/widgets/app_text.dart';
import '../../../../utils/utils.dart';
import '../../controllers/user_controller.dart';

class UsersScreen extends StatelessWidget {
  UsersScreen({super.key});

  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Users Screen')),
      body: Obx(
        () => userController.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : userController.users.value.users?.isEmpty ?? true
            ? Center(
                child: AppText(text: 'No users found', size: FontSize.M),
              )
            : ListView.builder(
                itemBuilder: (context, index) {
                  final user = userController.users.value.users?[index];
                  return ListTile(
                    title: AppText(
                      text: user?.firstName ?? 'No Name',
                      size: FontSize.M,
                    ),
                  );
                },
                itemCount: userController.users.value.users?.length,
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          AppResult<void> result = await userController.fetchAllUsers();
          if (result.error != null) {
            Utils.handleError(result.error, context: context);
          }
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
