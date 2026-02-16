import 'package:get/get.dart';

import 'controllers/user_controller.dart';
import 'data/repositories/users_repository.dart';

class UsersBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UsersRepository(client: Get.find()));
    Get.lazyPut(() => UserController(repository: Get.find()));
  }
}
