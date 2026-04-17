import '../../domain/entities/entities.dart';

/// Data model for ActivityItem with JSON serialization.
class ActivityItemModel extends ActivityItem {
  const ActivityItemModel({
    required super.id,
    required super.userId,
    required super.type,
    required super.titleEn,
    required super.titleUr,
    required super.status,
    required super.createdAt,
  });

  factory ActivityItemModel.fromJson(Map<String, dynamic> json) {
    return ActivityItemModel(
      id: json['id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      type: json['type'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? '',
      titleUr: json['title_ur'] as String? ?? '',
      status: json['status'] as String? ?? '',
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'type': type,
        'title_en': titleEn,
        'title_ur': titleUr,
        'status': status,
      };
}
