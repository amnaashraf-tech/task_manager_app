part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const SPLASH = _Paths.SPLASH;

  static const LOGIN = _Paths.LOGIN;
  static const REGISTER = _Paths.REGISTER;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;

  static const HOME = _Paths.HOME;

  static const TASK_LIST = _Paths.TASK_LIST;
  static const ADD_TASK = _Paths.ADD_TASK;
  static const EDIT_TASK = _Paths.EDIT_TASK;
  static const TASK_DETAILS = _Paths.TASK_DETAILS;

  static const LOGOUT = _Paths.LOGOUT;
}

abstract class _Paths {
  _Paths._();

  static const SPLASH = '/splash';

  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const FORGOT_PASSWORD = '/forgot-password';

  static const HOME = '/home';

  static const TASK_LIST = '/tasks';
  static const ADD_TASK = '/add-task';
  static const EDIT_TASK = '/edit-task';
  static const TASK_DETAILS = '/task-details';

  static const LOGOUT = '/logout';
}