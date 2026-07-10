import '../../../core/base/base_cubit.dart';
import 'auth_state.dart';

class AuthCubit extends BaseCubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    // Simulate brief network delay
    await Future.delayed(const Duration(milliseconds: 1200));
    if (username.trim().isNotEmpty && password.trim().length >= 4) {
      emit(const AuthSuccess("Hamad Saad Khalid"));
    } else {
      emit(const AuthError("Invalid username or password. Required length >= 4."));
    }
  }

  void logout() {
    emit(AuthInitial());
  }
}
