import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'presentation/screens/users_screen.dart';
import 'users_bindings.dart';

class UsersModule {
  static String route = '/users';
  static Widget usersScreen() => UsersScreen();
  static Bindings usersScreenBindings() => UsersBindings();
}
