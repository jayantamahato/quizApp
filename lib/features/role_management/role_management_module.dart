import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'role_management_binding.dart';
import 'views/screens/role_selector_screen.dart';

class RoleManagementModule {
  static String route = '/role-choosing';
  static Widget roleSelectionScreen() => RoleSelectorScreen();
  static Bindings roleSelectionBinding() => RoleManagementBinding();
}
