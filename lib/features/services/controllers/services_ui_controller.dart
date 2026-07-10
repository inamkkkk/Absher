import 'package:get/get.dart';
import '../../../core/base/base_getx_controller.dart';

class ServicesUiController extends BaseGetxController {
  final searchQuery = "".obs;
  final showPersonalizeBanner = true.obs;

  void updateSearch(String val) {
    searchQuery.value = val;
  }

  void closePersonalizeBanner() {
    showPersonalizeBanner.value = false;
  }
}
