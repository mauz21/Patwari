import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/repositories.dart';

// ══════════════════════════════════════════════════════════════
// EVENTS
// ══════════════════════════════════════════════════════════════
abstract class FardEvent extends Equatable {
  const FardEvent();
  @override
  List<Object?> get props => [];
}

class LoadProvinces extends FardEvent {}

class SelectProvince extends FardEvent {
  final String province;
  const SelectProvince(this.province);
  @override
  List<Object?> get props => [province];
}

class SelectDistrict extends FardEvent {
  final String district;
  const SelectDistrict(this.district);
  @override
  List<Object?> get props => [district];
}

class SelectTehsil extends FardEvent {
  final String tehsil;
  const SelectTehsil(this.tehsil);
  @override
  List<Object?> get props => [tehsil];
}

class SelectMauza extends FardEvent {
  final String mauza;
  const SelectMauza(this.mauza);
  @override
  List<Object?> get props => [mauza];
}

class UpdateKhasraNo extends FardEvent {
  final String khasraNo;
  const UpdateKhasraNo(this.khasraNo);
  @override
  List<Object?> get props => [khasraNo];
}

class SubmitFardRequest extends FardEvent {}

// ══════════════════════════════════════════════════════════════
// STATE
// ══════════════════════════════════════════════════════════════
class FardState extends Equatable {
  final List<String> provinces;
  final List<String> districts;
  final List<String> tehsils;
  final List<String> mauzas;
  final String? selectedProvince;
  final String? selectedDistrict;
  final String? selectedTehsil;
  final String? selectedMauza;
  final String khasraNo;
  final bool isLoading;
  final bool isSubmitting;
  final bool isSubmitted;
  final String? error;

  const FardState({
    this.provinces = const [],
    this.districts = const [],
    this.tehsils = const [],
    this.mauzas = const [],
    this.selectedProvince,
    this.selectedDistrict,
    this.selectedTehsil,
    this.selectedMauza,
    this.khasraNo = '',
    this.isLoading = false,
    this.isSubmitting = false,
    this.isSubmitted = false,
    this.error,
  });

  double get processingFee => 500;
  double get verificationFee => 1200;
  double get serviceCharges => 150;
  double get totalFee => processingFee + verificationFee + serviceCharges;

  bool get isFormValid =>
      selectedProvince != null &&
      selectedDistrict != null &&
      selectedTehsil != null &&
      selectedMauza != null &&
      khasraNo.isNotEmpty;

  FardState copyWith({
    List<String>? provinces,
    List<String>? districts,
    List<String>? tehsils,
    List<String>? mauzas,
    String? selectedProvince,
    String? selectedDistrict,
    String? selectedTehsil,
    String? selectedMauza,
    String? khasraNo,
    bool? isLoading,
    bool? isSubmitting,
    bool? isSubmitted,
    String? error,
    bool clearDistrict = false,
    bool clearTehsil = false,
    bool clearMauza = false,
  }) {
    return FardState(
      provinces: provinces ?? this.provinces,
      districts: districts ?? this.districts,
      tehsils: tehsils ?? this.tehsils,
      mauzas: mauzas ?? this.mauzas,
      selectedProvince: selectedProvince ?? this.selectedProvince,
      selectedDistrict: clearDistrict ? null : (selectedDistrict ?? this.selectedDistrict),
      selectedTehsil: clearTehsil ? null : (selectedTehsil ?? this.selectedTehsil),
      selectedMauza: clearMauza ? null : (selectedMauza ?? this.selectedMauza),
      khasraNo: khasraNo ?? this.khasraNo,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        provinces, districts, tehsils, mauzas,
        selectedProvince, selectedDistrict, selectedTehsil, selectedMauza,
        khasraNo, isLoading, isSubmitting, isSubmitted, error,
      ];
}

// ══════════════════════════════════════════════════════════════
// BLOC
// ══════════════════════════════════════════════════════════════
class FardBloc extends Bloc<FardEvent, FardState> {
  final FardRepository _repository;

  FardBloc(this._repository) : super(const FardState()) {
    on<LoadProvinces>(_onLoadProvinces);
    on<SelectProvince>(_onSelectProvince);
    on<SelectDistrict>(_onSelectDistrict);
    on<SelectTehsil>(_onSelectTehsil);
    on<SelectMauza>(_onSelectMauza);
    on<UpdateKhasraNo>(_onUpdateKhasraNo);
    on<SubmitFardRequest>(_onSubmitFardRequest);
  }

  Future<void> _onLoadProvinces(
    LoadProvinces event,
    Emitter<FardState> emit,
  ) async {
    final provinces = await _repository.getProvinces();
    emit(state.copyWith(provinces: provinces));
  }

  Future<void> _onSelectProvince(
    SelectProvince event,
    Emitter<FardState> emit,
  ) async {
    emit(state.copyWith(
      selectedProvince: event.province,
      clearDistrict: true,
      clearTehsil: true,
      clearMauza: true,
      districts: [],
      tehsils: [],
      mauzas: [],
      isLoading: true,
    ));
    final districts = await _repository.getDistricts(event.province);
    emit(state.copyWith(districts: districts, isLoading: false));
  }

  Future<void> _onSelectDistrict(
    SelectDistrict event,
    Emitter<FardState> emit,
  ) async {
    emit(state.copyWith(
      selectedDistrict: event.district,
      clearTehsil: true,
      clearMauza: true,
      tehsils: [],
      mauzas: [],
      isLoading: true,
    ));
    final tehsils = await _repository.getTehsils(event.district);
    emit(state.copyWith(tehsils: tehsils, isLoading: false));
  }

  Future<void> _onSelectTehsil(
    SelectTehsil event,
    Emitter<FardState> emit,
  ) async {
    emit(state.copyWith(
      selectedTehsil: event.tehsil,
      clearMauza: true,
      mauzas: [],
      isLoading: true,
    ));
    final mauzas = await _repository.getMauzas(event.tehsil);
    emit(state.copyWith(mauzas: mauzas, isLoading: false));
  }

  void _onSelectMauza(SelectMauza event, Emitter<FardState> emit) {
    emit(state.copyWith(selectedMauza: event.mauza));
  }

  void _onUpdateKhasraNo(UpdateKhasraNo event, Emitter<FardState> emit) {
    emit(state.copyWith(khasraNo: event.khasraNo));
  }

  Future<void> _onSubmitFardRequest(
    SubmitFardRequest event,
    Emitter<FardState> emit,
  ) async {
    if (!state.isFormValid) return;
    emit(state.copyWith(isSubmitting: true, error: null));
    try {
      final request = FardRequest(
        id: '',
        userId: 'demo-user',
        khasraNo: state.khasraNo,
        province: state.selectedProvince!,
        district: state.selectedDistrict!,
        tehsil: state.selectedTehsil!,
        mauza: state.selectedMauza!,
        status: 'PENDING',
        processingFee: state.processingFee,
        verificationFee: state.verificationFee,
        serviceCharges: state.serviceCharges,
        totalFee: state.totalFee,
        createdAt: DateTime.now(),
      );
      await _repository.submitFardRequest(request);
      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }
}
