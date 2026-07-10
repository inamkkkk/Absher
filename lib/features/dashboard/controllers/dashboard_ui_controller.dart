import 'package:get/get.dart';
import '../../../core/base/base_getx_controller.dart';

class DashboardUiController extends BaseGetxController {
  // Bottom navbar navigation index
  final currentNavIndex = 0.obs;
  
  // Carousel scroll index for digital documents
  final currentDocIndex = 0.obs;

  void changeNavIndex(int index) {
    currentNavIndex.value = index;
  }

  void changeDocIndex(int index) {
    currentDocIndex.value = index;
  }
}
