import 'package:get/get.dart';

class ProfileUiController extends GetxController {
  final isArabicMode = false.obs;
  final notificationsEnabled = true.obs;
  final biometricEnabled = false.obs;
  final locationEnabled = true.obs;

  void toggleLanguage(bool value) {
    isArabicMode.value = value;
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }

  void toggleBiometrics(bool value) {
    biometricEnabled.value = value;
  }
  
  void toggleLocation(bool value) {
    locationEnabled.value = value;
  }
}
