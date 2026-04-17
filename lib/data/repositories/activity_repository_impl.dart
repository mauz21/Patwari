import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/remote/supabase_datasource.dart';

/// Implementation of ActivityRepository backed by Supabase.
class ActivityRepositoryImpl implements ActivityRepository {
  final SupabaseDataSource _dataSource;

  ActivityRepositoryImpl(this._dataSource);

  @override
  Future<List<ActivityItem>> getRecentActivity(String userId) =>
      _dataSource.getRecentActivity(userId);

  @override
  Stream<List<ActivityItem>> watchActivity(String userId) =>
      _dataSource.watchActivity(userId);
}
