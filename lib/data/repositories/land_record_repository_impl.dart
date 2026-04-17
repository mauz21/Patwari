import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/remote/supabase_datasource.dart';

/// Implementation of LandRecordRepository backed by Supabase.
class LandRecordRepositoryImpl implements LandRecordRepository {
  final SupabaseDataSource _dataSource;

  LandRecordRepositoryImpl(this._dataSource);

  @override
  Future<List<LandRecord>> searchRecords(String query) =>
      _dataSource.searchRecords(query);

  @override
  Future<LandRecord> getRecordById(String id) =>
      _dataSource.getRecordById(id);

  @override
  Future<List<LandRecord>> getRecentRecords() =>
      _dataSource.getRecentRecords();

  @override
  Stream<List<LandRecord>> watchRecords() => _dataSource.watchRecords();
}
