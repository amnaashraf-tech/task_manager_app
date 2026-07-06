import 'package:get/get.dart';
import 'package:task_manager/app/modules/authentication/views/forgot_password_view.dart';
import 'package:task_manager/app/modules/authentication/views/login_view.dart';
import 'package:task_manager/app/modules/authentication/views/logout_view.dart';
import 'package:task_manager/app/modules/authentication/views/register_view.dart';
import 'package:task_manager/app/modules/task/views/task_list_view.dart.dart';


import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

import '../modules/authentication/bindings/authentication_binding.dart';


import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

import '../modules/task/bindings/task_binding.dart';
import '../modules/task/views/add_task_view.dart';
import '../modules/task/views/edit_task_view.dart';
import '../modules/task/views/task_details_view.dart';


part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: AuthenticationBinding(),
    ),

    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterView(),
      binding: AuthenticationBinding(),
    ),

    GetPage(
      name: Routes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: AuthenticationBinding(),
    ),

    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: Routes.TASK_LIST,
      page: () => const TaskListView(),
      binding: TaskBinding(),
    ),

    GetPage(
      name: Routes.ADD_TASK,
      page: () => const AddTaskView(),
      binding: TaskBinding(),
    ),

    GetPage(
      name: Routes.EDIT_TASK,
      page: () => const EditTaskView(),
      binding: TaskBinding(),
    ),

    GetPage(
      name: Routes.TASK_DETAILS,
      page: () => const TaskDetailsView(),
      binding: TaskBinding(),
    ),

    GetPage(
      name: Routes.LOGOUT,
      page: () => const LogoutView(),
      binding: AuthenticationBinding(),
    ),

  ];
}