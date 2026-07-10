import 'package:get/get.dart';
import '../../features/dashboard/controllers/dashboard_ui_controller.dart';
import '../../features/services/controllers/services_ui_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Put controllers globally or lazy dependencies
    Get.lazyPut(() => DashboardUiController(), fenix: true);
    Get.lazyPut(() => ServicesUiController(), fenix: true);
  }
}
