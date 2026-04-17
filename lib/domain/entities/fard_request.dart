import 'package:equatable/equatable.dart';

/// Fard request entity.
class FardRequest extends Equatable {
  final String id;
  final String userId;
  final String khasraNo;
  final String province;
  final String district;
  final String tehsil;
  final String mauza;
  final String status;
  final double processingFee;
  final double verificationFee;
  final double serviceCharges;
  final double totalFee;
  final DateTime createdAt;

  const FardRequest({
    required this.id,
    required this.userId,
    required this.khasraNo,
    required this.province,
    required this.district,
    required this.tehsil,
    required this.mauza,
    required this.status,
    required this.processingFee,
    required this.verificationFee,
    required this.serviceCharges,
    required this.totalFee,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id];
}
