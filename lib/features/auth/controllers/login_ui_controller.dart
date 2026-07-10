import 'package:get/get.dart';
import '../../../core/base/base_getx_controller.dart';

class LoginUiController extends BaseGetxController {
  final obscurePassword = true.obs;
  final rememberMe = false.obs;

  void toggleObscure() => obscurePassword.value = !obscurePassword.value;
  void toggleRememberMe(bool value) => rememberMe.value = value;
}
