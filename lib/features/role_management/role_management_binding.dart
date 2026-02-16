import 'package:get/get.dart';

import 'controllers/role_management_controller.dart';

class RoleManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RoleManagementController());
  }
}
