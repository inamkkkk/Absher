import '../../../core/base/base_cubit.dart';
import 'dashboard_state.dart';

class DashboardCubit extends BaseCubit<DashboardState> {
  DashboardCubit() : super(DashboardInitial());

  void loadDashboardData() {
    emit(DashboardLoading());
    // In mock setup we directly success payload
    emit(const DashboardLoaded({
      "name": "Hamad Saad Khalid",
      "idNo": "12496",
    }));
  }
}
