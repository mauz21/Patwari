import '../entities/entities.dart';

/// Abstract repository contract for land records.
abstract class LandRecordRepository {
  Future<List<LandRecord>> searchRecords(String query);
  Future<LandRecord> getRecordById(String id);
  Future<List<LandRecord>> getRecentRecords();
  Stream<List<LandRecord>> watchRecords();
}
