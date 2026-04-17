import 'package:equatable/equatable.dart';

/// Activity feed item entity.
class ActivityItem extends Equatable {
  final String id;
  final String userId;
  final String type;
  final String titleEn;
  final String titleUr;
  final String status;
  final DateTime createdAt;

  const ActivityItem({
    required this.id,
    required this.userId,
    required this.type,
    required this.titleEn,
    required this.titleUr,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id];
}
