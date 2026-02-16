import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagegen/core/common/widgets/bottom_sheet.dart';
import 'package:imagegen/core/common/widgets/primary_button.dart';
import 'package:imagegen/core/common/widgets/snack_bar.dart';

import '../../../core/common/widgets/alert_box.dart';
import '../../../core/common/widgets/app_text.dart';
import '../../../core/service/local_storage.dart';
import '../../../utils/utils.dart';
import '../../role_management/role_management_module.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () async {
      final role = await LocalStorage.instance.getRole();
      if (role.isNotEmpty) {
        Get.toNamed(RoleManagementModule.route);
      } else {
        Get.toNamed(RoleManagementModule.route);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Utils.screenHeight(context: context),
        width: Utils.screenWidth(context: context),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Spacer(),
              AppText(
                text: 'TriviaX',
                size: FontSize.XXL,
                weight: FontWeightOption.bold,
              ),
              Spacer(),

              SizedBox(
                height: 35,
                width: 35,
                child: CircularProgressIndicator(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
