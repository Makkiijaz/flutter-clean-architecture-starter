import 'package:dartz/dartz.dart';

abstract class DashboardDataSource {
  Future<Either<bool, bool>> getDashboardData();
}

class DashboardDataSourceImpl implements DashboardDataSource {
  @override
  Future<Either<bool, bool>> getDashboardData() async {
    throw UnimplementedError();
  }
}
