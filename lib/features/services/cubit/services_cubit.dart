import '../../../core/base/base_cubit.dart';
import 'services_state.dart';

class ServicesCubit extends BaseCubit<ServicesState> {
  ServicesCubit() : super(ServicesInitial());

  void loadServices() {
    emit(ServicesLoading());
    emit(const ServicesLoaded(
      [
        "Missing Documents",
        "Message through Plate",
        "Taqdeer",
        "Renew Driving License"
      ],
      [
        "Manage Appointments",
        "Document Delivery",
        "Manage Passport Requests",
        "Absher Travel",
        "Manage Authorizations",
        "Donate with Furijat"
      ]
    ));
  }
}
