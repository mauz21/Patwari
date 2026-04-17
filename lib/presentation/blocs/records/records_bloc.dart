import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/repositories.dart';

// ══════════════════════════════════════════════════════════════
// EVENTS
// ══════════════════════════════════════════════════════════════
abstract class RecordsEvent extends Equatable {
  const RecordsEvent();
  @override
  List<Object?> get props => [];
}

class LoadRecentRecords extends RecordsEvent {}

class SearchRecordsEvent extends RecordsEvent {
  final String query;
  const SearchRecordsEvent(this.query);
  @override
  List<Object?> get props => [query];
}

class LoadRecordDetail extends RecordsEvent {
  final String recordId;
  const LoadRecordDetail(this.recordId);
  @override
  List<Object?> get props => [recordId];
}

class WatchRecords extends RecordsEvent {}

// ══════════════════════════════════════════════════════════════
// STATE
// ══════════════════════════════════════════════════════════════
class RecordsState extends Equatable {
  final List<LandRecord> records;
  final LandRecord? selectedRecord;
  final bool isLoading;
  final String? error;
  final String searchQuery;

  const RecordsState({
    this.records = const [],
    this.selectedRecord,
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
  });

  RecordsState copyWith({
    List<LandRecord>? records,
    LandRecord? selectedRecord,
    bool? isLoading,
    String? error,
    String? searchQuery,
  }) {
    return RecordsState(
      records: records ?? this.records,
      selectedRecord: selectedRecord ?? this.selectedRecord,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [records, selectedRecord, isLoading, error, searchQuery];
}

// ══════════════════════════════════════════════════════════════
// BLOC
// ══════════════════════════════════════════════════════════════
class RecordsBloc extends Bloc<RecordsEvent, RecordsState> {
  final LandRecordRepository _repository;

  RecordsBloc(this._repository) : super(const RecordsState()) {
    on<LoadRecentRecords>(_onLoadRecentRecords);
    on<SearchRecordsEvent>(_onSearchRecords);
    on<LoadRecordDetail>(_onLoadRecordDetail);
    on<WatchRecords>(_onWatchRecords);
  }

  Future<void> _onLoadRecentRecords(
    LoadRecentRecords event,
    Emitter<RecordsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final records = await _repository.getRecentRecords();
      emit(state.copyWith(records: records, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onSearchRecords(
    SearchRecordsEvent event,
    Emitter<RecordsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null, searchQuery: event.query));
    try {
      final records = await _repository.searchRecords(event.query);
      emit(state.copyWith(records: records, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onLoadRecordDetail(
    LoadRecordDetail event,
    Emitter<RecordsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final record = await _repository.getRecordById(event.recordId);
      emit(state.copyWith(selectedRecord: record, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onWatchRecords(
    WatchRecords event,
    Emitter<RecordsState> emit,
  ) async {
    await emit.forEach(
      _repository.watchRecords(),
      onData: (records) => state.copyWith(records: records, isLoading: false),
      onError: (e, _) => state.copyWith(isLoading: false, error: e.toString()),
    );
  }
}
