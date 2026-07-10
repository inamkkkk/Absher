import 'package:equatable/equatable.dart';

sealed class AppointmentState extends Equatable {
  const AppointmentState();

  @override
  List<Object?> get props => [];
}

class AppointmentInitial extends AppointmentState {}

class AppointmentLoading extends AppointmentState {}

class AppointmentSlotsLoaded extends AppointmentState {
  final List<String> slots;

  const AppointmentSlotsLoaded(this.slots);

  @override
  List<Object?> get props => [slots];
}

class AppointmentBookingInProgress extends AppointmentState {}

class AppointmentBookingSuccess extends AppointmentState {}

class AppointmentError extends AppointmentState {
  final String message;

  const AppointmentError(this.message);

  @override
  List<Object?> get props => [message];
}
