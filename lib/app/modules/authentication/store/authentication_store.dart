import 'package:get/get.dart';
import 'package:task_manager/app/services/auth_service.dart';

class AuthenticationStore {
  AuthenticationStore();

  final AuthService authService = AuthService.instance;

  final RxBool isLoading = false.obs;

  final RxBool obscurePassword = true.obs;
}