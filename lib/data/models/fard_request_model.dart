import '../../domain/entities/entities.dart';

/// Data model for FardRequest with JSON serialization.
class FardRequestModel extends FardRequest {
  const FardRequestModel({
    required super.id,
    required super.userId,
    required super.khasraNo,
    required super.province,
    required super.district,
    required super.tehsil,
    required super.mauza,
    required super.status,
    required super.processingFee,
    required super.verificationFee,
    required super.serviceCharges,
    required super.totalFee,
    required super.createdAt,
  });

  factory FardRequestModel.fromJson(Map<String, dynamic> json) {
    return FardRequestModel(
      id: json['id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      khasraNo: json['khasra_no'] as String? ?? '',
      province: json['province'] as String? ?? '',
      district: json['district'] as String? ?? '',
      tehsil: json['tehsil'] as String? ?? '',
      mauza: json['mauza'] as String? ?? '',
      status: json['status'] as String? ?? 'PENDING',
      processingFee: (json['processing_fee'] as num?)?.toDouble() ?? 500,
      verificationFee:
          (json['verification_fee'] as num?)?.toDouble() ?? 1200,
      serviceCharges:
          (json['service_charges'] as num?)?.toDouble() ?? 150,
      totalFee: (json['total_fee'] as num?)?.toDouble() ?? 1850,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'khasra_no': khasraNo,
        'province': province,
        'district': district,
        'tehsil': tehsil,
        'mauza': mauza,
        'status': status,
        'processing_fee': processingFee,
        'verification_fee': verificationFee,
        'service_charges': serviceCharges,
        'total_fee': totalFee,
      };
}
