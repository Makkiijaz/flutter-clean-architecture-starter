import 'package:dartz/dartz.dart';
import '/pages/dashboard/domain/repository/dashboard_repository.dart';

import '../datasource/dashboard_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardDataSource dataSource;

  DashboardRepositoryImpl(this.dataSource);

  @override
  Future<Either<bool, bool>> getDashboardData() async {
    return await dataSource.getDashboardData();
  }
}
