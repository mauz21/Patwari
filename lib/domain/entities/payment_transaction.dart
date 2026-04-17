import 'package:equatable/equatable.dart';

/// Payment transaction entity.
class PaymentTransaction extends Equatable {
  final String id;
  final String userId;
  final String serviceType;
  final String serviceTypeUr;
  final double amount;
  final String status;
  final String referenceId;
  final DateTime createdAt;

  const PaymentTransaction({
    required this.id,
    required this.userId,
    required this.serviceType,
    this.serviceTypeUr = '',
    required this.amount,
    required this.status,
    required this.referenceId,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id];
}
