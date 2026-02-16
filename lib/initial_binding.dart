import 'package:get/get.dart';

import 'core/network/http_client.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HttpClient());
  }
}
