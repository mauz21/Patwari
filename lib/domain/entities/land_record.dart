import 'package:equatable/equatable.dart';

/// Land record entity — core domain model.
class LandRecord extends Equatable {
  final String id;
  final String khasraNo;
  final String khewatNo;
  final String mauza;
  final String tehsil;
  final String district;
  final String province;
  final String ownerName;
  final String ownerNameUr;
  final String ownerCnicMasked;
  final double areaKanal;
  final double areaMarla;
  final String landType;
  final double marketValue;
  final String encumbranceStatus;
  final DateTime? lastMutationDate;
  final String? mutationNo;
  final bool isVerified;
  final String? sharePercentage;
  final DateTime createdAt;

  const LandRecord({
    required this.id,
    required this.khasraNo,
    required this.khewatNo,
    required this.mauza,
    required this.tehsil,
    required this.district,
    required this.province,
    required this.ownerName,
    this.ownerNameUr = '',
    required this.ownerCnicMasked,
    required this.areaKanal,
    required this.areaMarla,
    required this.landType,
    required this.marketValue,
    required this.encumbranceStatus,
    this.lastMutationDate,
    this.mutationNo,
    required this.isVerified,
    this.sharePercentage,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, khasraNo];
}
