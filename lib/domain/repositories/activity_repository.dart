import '../entities/entities.dart';

/// Abstract repository contract for activity feed.
abstract class ActivityRepository {
  Future<List<ActivityItem>> getRecentActivity(String userId);
  Stream<List<ActivityItem>> watchActivity(String userId);
}
