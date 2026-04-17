import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/repositories.dart';

// ══════════════════════════════════════════════════════════════
// EVENTS
// ══════════════════════════════════════════════════════════════
abstract class SearchEvent extends Equatable {
  const SearchEvent();
  @override
  List<Object?> get props => [];
}

class SearchQueryChanged extends SearchEvent {
  final String query;
  final String? filterType;

  const SearchQueryChanged(this.query, {this.filterType});

  @override
  List<Object?> get props => [query, filterType];
}

class SearchFilterChanged extends SearchEvent {
  final String filterType;

  const SearchFilterChanged(this.filterType);

  @override
  List<Object?> get props => [filterType];
}

class SearchPerformed extends SearchEvent {
  final String query;

  const SearchPerformed(this.query);

  @override
  List<Object?> get props => [query];
}

class LoadRecentRecords extends SearchEvent {
  const LoadRecentRecords();
}

class ClearSearch extends SearchEvent {
  const ClearSearch();
}

// ══════════════════════════════════════════════════════════════
// STATE
// ══════════════════════════════════════════════════════════════
class SearchState extends Equatable {
  final String query;
  final List<LandRecord> results;
  final List<LandRecord> recentRecords;
  final String selectedFilter;
  final bool isLoading;
  final bool hasPerformed;
  final String? error;

  const SearchState({
    this.query = '',
    this.results = const [],
    this.recentRecords = const [],
    this.selectedFilter = 'All',
    this.isLoading = false,
    this.hasPerformed = false,
    this.error,
  });

  SearchState copyWith({
    String? query,
    List<LandRecord>? results,
    List<LandRecord>? recentRecords,
    String? selectedFilter,
    bool? isLoading,
    bool? hasPerformed,
    String? error,
    bool clearError = false,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      recentRecords: recentRecords ?? this.recentRecords,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      isLoading: isLoading ?? this.isLoading,
      hasPerformed: hasPerformed ?? this.hasPerformed,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
        query,
        results,
        recentRecords,
        selectedFilter,
        isLoading,
        hasPerformed,
        error,
      ];
}

// ══════════════════════════════════════════════════════════════
// BLOC
// ══════════════════════════════════════════════════════════════
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final LandRecordRepository _repository;

  SearchBloc(this._repository) : super(const SearchState()) {
    on<SearchQueryChanged>(_onQueryChanged);
    on<SearchFilterChanged>(_onFilterChanged);
    on<SearchPerformed>(_onSearchPerformed);
    on<LoadRecentRecords>(_onLoadRecentRecords);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    emit(state.copyWith(query: event.query));
  }

  Future<void> _onFilterChanged(
    SearchFilterChanged event,
    Emitter<SearchState> emit,
  ) async {
    emit(state.copyWith(selectedFilter: event.filterType, results: []));
  }

  Future<void> _onSearchPerformed(
    SearchPerformed event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      emit(state.copyWith(hasPerformed: false, results: []));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final results = await _repository.searchRecords(event.query);

      // Filter by selected type if not 'All'
      final filtered = state.selectedFilter == 'All'
          ? results
          : results
              .where((r) => _matchesFilter(r, state.selectedFilter))
              .toList();

      emit(state.copyWith(
        results: filtered,
        isLoading: false,
        hasPerformed: true,
        query: event.query,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Search failed: ${e.toString()}',
      ));
    }
  }

  Future<void> _onLoadRecentRecords(
    LoadRecentRecords event,
    Emitter<SearchState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      final recent = await _repository.getRecentRecords();
      emit(state.copyWith(
        recentRecords: recent,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Failed to load recent records: ${e.toString()}',
      ));
    }
  }

  Future<void> _onClearSearch(
    ClearSearch event,
    Emitter<SearchState> emit,
  ) async {
    emit(const SearchState());
  }

  bool _matchesFilter(LandRecord record, String filter) {
    switch (filter) {
      case 'Fard':
        return true; // Would check record type
      case 'Intiqal':
        return true; // Would check if ownership transfer
      case 'Jamabandi':
        return true; // Would check if jamabandi
      case 'Shajra':
        return true; // Would check if shajra document
      default:
        return true;
    }
  }
}
