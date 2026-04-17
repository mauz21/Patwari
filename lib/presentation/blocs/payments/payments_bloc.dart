import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/repositories.dart';

// ══════════════════════════════════════════════════════════════
// EVENTS
// ══════════════════════════════════════════════════════════════
abstract class PaymentsEvent extends Equatable {
  const PaymentsEvent();
  @override
  List<Object?> get props => [];
}

class LoadTransactions extends PaymentsEvent {
  final String userId;
  const LoadTransactions(this.userId);
  @override
  List<Object?> get props => [userId];
}

class LoadMoreTransactions extends PaymentsEvent {}

// ══════════════════════════════════════════════════════════════
// STATE
// ══════════════════════════════════════════════════════════════
class PaymentsState extends Equatable {
  final List<PaymentTransaction> transactions;
  final double totalSpent;
  final bool isLoading;
  final String? error;

  const PaymentsState({
    this.transactions = const [],
    this.totalSpent = 0,
    this.isLoading = false,
    this.error,
  });

  PaymentsState copyWith({
    List<PaymentTransaction>? transactions,
    double? totalSpent,
    bool? isLoading,
    String? error,
  }) {
    return PaymentsState(
      transactions: transactions ?? this.transactions,
      totalSpent: totalSpent ?? this.totalSpent,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [transactions, totalSpent, isLoading, error];
}

// ══════════════════════════════════════════════════════════════
// BLOC
// ══════════════════════════════════════════════════════════════
class PaymentsBloc extends Bloc<PaymentsEvent, PaymentsState> {
  final PaymentRepository _repository;

  PaymentsBloc(this._repository) : super(const PaymentsState()) {
    on<LoadTransactions>(_onLoadTransactions);
  }

  Future<void> _onLoadTransactions(
    LoadTransactions event,
    Emitter<PaymentsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final transactions = await _repository.getTransactions(event.userId);
      final totalSpent = await _repository.getTotalSpent(event.userId);
      emit(state.copyWith(
        transactions: transactions,
        totalSpent: totalSpent,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
