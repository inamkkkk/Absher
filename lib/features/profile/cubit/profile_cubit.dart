import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  void loadProfile() async {
    emit(ProfileLoading());
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Mock data
    final data = {
      'name': 'Hamza Ahmed',
      'id': '1047892341',
      'phone': '+966 50 123 4567',
      'email': 'hamza.ahmed@example.com',
    };

    emit(ProfileLoaded(data));
  }

  void logout() async {
    // Actually you would clear token and go Home.
    // For now we just emit a fresh state or some logout state.
    emit(ProfileInitial()); 
  }
}
