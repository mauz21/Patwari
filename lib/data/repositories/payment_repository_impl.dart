import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/remote/supabase_datasource.dart';

/// Implementation of PaymentRepository backed by Supabase.
class PaymentRepositoryImpl implements PaymentRepository {
  final SupabaseDataSource _dataSource;

  PaymentRepositoryImpl(this._dataSource);

  @override
  Future<List<PaymentTransaction>> getTransactions(String userId) =>
      _dataSource.getTransactions(userId);

  @override
  Future<double> getTotalSpent(String userId) async {
    final transactions = await _dataSource.getTransactions(userId);
    return transactions.fold<double>(
      0,
      (sum, t) => t.status == 'SUCCESS' ? sum + t.amount : sum,
    );
  }
}
