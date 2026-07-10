import 'package:get/get.dart';

abstract class BaseGetxController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    // Common initialization logging/analytics tracer can go here
  }

  @override
  void onClose() {
    // Clean resource operations can go here
    super.onClose();
  }
}
