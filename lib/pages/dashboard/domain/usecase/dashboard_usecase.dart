import 'package:dartz/dartz.dart';

import '../repository/dashboard_repository.dart';

class DashboardUseCase {
  final DashboardRepository repository;

  DashboardUseCase(this.repository);

  Future<Either<bool, bool>> call() async {
    return await repository.getDashboardData();
  }
}
