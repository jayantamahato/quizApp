import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/constants/app_constant.dart';
import 'core/theme/dark.dart';
import 'core/theme/light.dart';
import 'initial_binding.dart';
import 'route.dart';

void main() {
  if (AppConstant.init()) {
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      darkTheme: darkTheme(),
      theme: lightTheme(),
      themeMode: ThemeMode.system,
      initialRoute: '/',
      getPages: pages,
      initialBinding: InitialBinding(),
    );
  }
}
