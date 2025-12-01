import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecase/dashboard_usecase.dart';
import '../state/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardUseCase dashboardUseCase;
  DashboardCubit(this.dashboardUseCase) : super(DashboardInitial());

  Future<void> getDashboardData() async {
    emit(DashboardLoading());
    final result = await dashboardUseCase();
    result.fold(
      (failure) => emit(DashboardError(failure.toString())),
      (data) => emit(DashboardLoaded()),
    );
  }
}
