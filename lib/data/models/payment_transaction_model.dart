import '../../domain/entities/entities.dart';

/// Data model for PaymentTransaction with JSON serialization.
class PaymentTransactionModel extends PaymentTransaction {
  const PaymentTransactionModel({
    required super.id,
    required super.userId,
    required super.serviceType,
    super.serviceTypeUr,
    required super.amount,
    required super.status,
    required super.referenceId,
    required super.createdAt,
  });

  factory PaymentTransactionModel.fromJson(Map<String, dynamic> json) {
    return PaymentTransactionModel(
      id: json['id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      serviceType: json['service_type'] as String? ?? '',
      serviceTypeUr: json['service_type_ur'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      status: json['status'] as String? ?? 'PENDING',
      referenceId: json['reference_id'] as String? ?? '',
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'service_type': serviceType,
        'amount': amount,
        'status': status,
        'reference_id': referenceId,
      };
}
