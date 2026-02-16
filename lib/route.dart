import 'package:get/get.dart';
import 'features/on_boarding/on_boarding_module.dart';
import 'features/role_management/role_management_module.dart';
import 'features/account_management/users_module.dart';

List<GetPage<dynamic>> pages = [
  GetPage(
    name: OnBoardingModule.splashScreenRoute,
    page: OnBoardingModule.splashScreen,
    binding: OnBoardingModule.splashScreenBindings(),
  ),
  GetPage(
    name: UsersModule.route,
    page: UsersModule.usersScreen,
    binding: UsersModule.usersScreenBindings(),
  ),
  GetPage(
    name: RoleManagementModule.route,
    page: RoleManagementModule.roleSelectionScreen,
    binding: RoleManagementModule.roleSelectionBinding(),
  ),
];
