import 'package:get/get.dart';

class RoleManagementController extends GetxController {
  RxBool isLoading = false.obs;
  RxString selectedRole = 'Admin'.obs;

  void selectRole(String role) {
    selectedRole.value = role;
  }
}
