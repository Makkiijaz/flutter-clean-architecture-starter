import 'package:dartz/dartz.dart';

abstract class DashboardRepository {
  Future<Either<bool, bool>> getDashboardData();
}
