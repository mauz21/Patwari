import '../entities/entities.dart';

/// Abstract repository contract for payment transactions.
abstract class PaymentRepository {
  Future<List<PaymentTransaction>> getTransactions(String userId);
  Future<double> getTotalSpent(String userId);
}
