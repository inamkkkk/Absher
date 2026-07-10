import 'package:flutter_bloc/flutter_bloc.dart';
import 'appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  AppointmentCubit() : super(AppointmentInitial());

  void loadAvailableSlots(String serviceId, DateTime date) async {
    emit(AppointmentLoading());
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock time slots
    final slots = [
      '09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM',
      '11:00 AM', '01:00 PM', '01:30 PM', '02:00 PM',
    ];

    emit(AppointmentSlotsLoaded(slots));
  }

  void bookSlot(String slotId) async {
    emit(AppointmentBookingInProgress());
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(AppointmentBookingSuccess());
  }
}
