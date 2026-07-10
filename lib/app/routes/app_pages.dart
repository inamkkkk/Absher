import 'package:get/get.dart';
import '../../features/auth/controllers/login_ui_controller.dart';
import '../../features/auth/view/login_screen.dart';
import '../../features/dashboard/view/dashboard_screen.dart';
import '../../features/services/view/my_services_screen.dart';
import '../../features/services/view/other_services_screen.dart';
import '../../features/documents/controllers/document_ui_controller.dart';
import '../../features/documents/view/citizen_id_detail_screen.dart';
import '../../features/documents/view/passport_detail_screen.dart';
import '../../features/documents/view/family_card_detail_screen.dart';
import '../../features/documents/view/vehicle_detail_screen.dart';

import '../../features/appointments/controllers/appointment_ui_controller.dart';
import '../../features/appointments/view/book_appointment_screen.dart';

import '../../features/profile/controllers/profile_ui_controller.dart';
import '../../features/profile/view/profile_screen.dart';
import '../../features/services/view/generic_service_screen.dart';
import '../../features/services/view/missing_documents_screen.dart';
import '../../features/services/view/message_through_plate_screen.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LoginUiController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const DashboardScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.myServices,
      page: () => const MyServicesScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.otherServices,
      page: () => const OtherServicesScreen(),
      transition: Transition.fadeIn,
    ),
    // Documents
    GetPage(
      name: AppRoutes.citizenId,
      page: () => const CitizenIdDetailScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DocumentUiController())),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.passport,
      page: () => const PassportDetailScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DocumentUiController())),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.familyCard,
      page: () => const FamilyCardDetailScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DocumentUiController())),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.vehicle,
      page: () => const VehicleDetailScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DocumentUiController())),
      transition: Transition.rightToLeft,
    ),
    // Appointments
    GetPage(
      name: AppRoutes.bookAppointment,
      page: () => const BookAppointmentScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => AppointmentUiController())),
      transition: Transition.downToUp,
    ),
    // Profile
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ProfileUiController())),
      transition: Transition.fadeIn,
    ),
    // Generic Service
    GetPage(
      name: AppRoutes.genericService,
      page: () => const GenericServiceScreen(),
      transition: Transition.rightToLeft,
    ),
    // Custom Services
    GetPage(
      name: AppRoutes.missingDocuments,
      page: () => const MissingDocumentsScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.messageThroughPlate,
      page: () => const MessageThroughPlateScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
