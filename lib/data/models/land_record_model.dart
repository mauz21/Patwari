import '../../domain/entities/entities.dart';

/// Data model for LandRecord with JSON serialization.
class LandRecordModel extends LandRecord {
  const LandRecordModel({
    required super.id,
    required super.khasraNo,
    required super.khewatNo,
    required super.mauza,
    required super.tehsil,
    required super.district,
    required super.province,
    required super.ownerName,
    super.ownerNameUr,
    required super.ownerCnicMasked,
    required super.areaKanal,
    required super.areaMarla,
    required super.landType,
    required super.marketValue,
    required super.encumbranceStatus,
    super.lastMutationDate,
    super.mutationNo,
    required super.isVerified,
    super.sharePercentage,
    required super.createdAt,
  });

  factory LandRecordModel.fromJson(Map<String, dynamic> json) {
    return LandRecordModel(
      id: json['id'] as String? ?? '',
      khasraNo: json['khasra_no'] as String? ?? '',
      khewatNo: json['khewat_no'] as String? ?? '',
      mauza: json['mauza'] as String? ?? '',
      tehsil: json['tehsil'] as String? ?? '',
      district: json['district'] as String? ?? '',
      province: json['province'] as String? ?? '',
      ownerName: json['owner_name'] as String? ?? '',
      ownerNameUr: json['owner_name_ur'] as String? ?? '',
      ownerCnicMasked: json['owner_cnic_masked'] as String? ?? '',
      areaKanal: (json['area_kanal'] as num?)?.toDouble() ?? 0,
      areaMarla: (json['area_marla'] as num?)?.toDouble() ?? 0,
      landType: json['land_type'] as String? ?? 'Agricultural',
      marketValue: (json['market_value'] as num?)?.toDouble() ?? 0,
      encumbranceStatus: json['encumbrance_status'] as String? ?? 'Clear',
      lastMutationDate: json['last_mutation_date'] != null
          ? DateTime.tryParse(json['last_mutation_date'] as String)
          : null,
      mutationNo: json['mutation_no'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
      sharePercentage: json['share_percentage'] as String?,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'khasra_no': khasraNo,
        'khewat_no': khewatNo,
        'mauza': mauza,
        'tehsil': tehsil,
        'district': district,
        'province': province,
        'owner_name': ownerName,
        'owner_name_ur': ownerNameUr,
        'owner_cnic_masked': ownerCnicMasked,
        'area_kanal': areaKanal,
        'area_marla': areaMarla,
        'land_type': landType,
        'market_value': marketValue,
        'encumbrance_status': encumbranceStatus,
        'last_mutation_date': lastMutationDate?.toIso8601String(),
        'mutation_no': mutationNo,
        'is_verified': isVerified,
        'share_percentage': sharePercentage,
        'created_at': createdAt.toIso8601String(),
      };
}
