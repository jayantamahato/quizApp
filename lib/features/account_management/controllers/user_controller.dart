import 'dart:developer';

import 'package:get/get.dart';

import '../../../core/app_result/result.dart';
import '../data/models/users_model.dart';
import '../data/repositories/users_repository.dart';

class UserController extends GetxController {
  final UsersRepository repository;
  UserController({required this.repository});
  RxBool isLoading = false.obs;
  Rx<UsersModel> users = UsersModel().obs;
  Future<AppResult<void>> fetchAllUsers() async {
    isLoading(true);
    AppResult<UsersModel> result = await repository.getAllUsers();
    if (result.success != null) {
      users.value = result.success?.data ?? UsersModel();
    }
    isLoading(false);
    return result;
  }
}
