import 'package:get_it/get_it.dart';
import 'package:kickstarter/pages/dashboard/presentation/bloc/cubit/dashboard_cubit.dart';

import '../../pages/dashboard/data/datasource/dashboard_datasource.dart';
import '../../pages/dashboard/data/repository/dashboard_reposoitory_imp.dart';
import '../../pages/dashboard/domain/repository/dashboard_repository.dart';
import '../../pages/dashboard/domain/usecase/dashboard_usecase.dart';

class Di {
  final sl = GetIt.I;

  Future<void> init() async {
    // ? Dashboard
    sl.registerLazySingleton<DashboardRepository>(
      () => DashboardRepositoryImpl(sl()),
    );
    sl.registerLazySingleton<DashboardUseCase>(() => DashboardUseCase(sl()));
    sl.registerLazySingleton<DashboardDataSource>(
      () => DashboardDataSourceImpl(),
    );
    sl.registerLazySingleton<DashboardCubit>(() => DashboardCubit(sl()));
  }
}
