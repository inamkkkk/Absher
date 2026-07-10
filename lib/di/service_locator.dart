import 'package:get_it/get_it.dart';
import '../features/auth/cubit/auth_cubit.dart';
import '../features/dashboard/cubit/dashboard_cubit.dart';
import '../features/services/cubit/services_cubit.dart';
import '../features/documents/cubit/document_detail_cubit.dart';
import '../features/appointments/cubit/appointment_cubit.dart';
import '../features/profile/cubit/profile_cubit.dart';

final sl = GetIt.instance;

void setupLocator() {
  // Register Cubits as factory (or lazy singleton depending on preference)
  sl.registerFactory(() => AuthCubit());
  sl.registerFactory(() => DashboardCubit());
  sl.registerFactory(() => ServicesCubit());
  sl.registerFactory(() => DocumentDetailCubit());
  sl.registerFactory(() => AppointmentCubit());
  sl.registerFactory(() => ProfileCubit());
}
