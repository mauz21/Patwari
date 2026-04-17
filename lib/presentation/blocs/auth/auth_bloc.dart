import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/repositories.dart';
import '../../../core/utils/formatters.dart';

// Helper function for CNIC masking
String maskCNIC(String cnic) => AppFormatters.maskCnic(cnic);

// ══════════════════════════════════════════════════════════════
// EVENTS
// ══════════════════════════════════════════════════════════════
abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String cnic;
  final String pin;

  const AuthLoginRequested({required this.cnic, required this.pin});

  @override
  List<Object?> get props => [cnic, pin];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthSessionCheckRequested extends AuthEvent {
  const AuthSessionCheckRequested();
}

// ══════════════════════════════════════════════════════════════
// STATE
// ══════════════════════════════════════════════════════════════
class AuthState extends Equatable {
  final bool isAuthenticated;
  final bool isLoading;
  final bool isLinkedFaceId;
  final String? userCnic;
  final String? userName;
  final String? error;

  const AuthState({
    this.isAuthenticated = false,
    this.isLoading = false,
    this.isLinkedFaceId = false,
    this.userCnic,
    this.userName,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isLoading,
    bool? isLinkedFaceId,
    String? userCnic,
    String? userName,
    String? error,
    bool clearError = false,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      isLinkedFaceId: isLinkedFaceId ?? this.isLinkedFaceId,
      userCnic: userCnic ?? this.userCnic,
      userName: userName ?? this.userName,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
        isAuthenticated,
        isLoading,
        isLinkedFaceId,
        userCnic,
        userName,
        error,
      ];
}

// ══════════════════════════════════════════════════════════════
// BLOC
// ══════════════════════════════════════════════════════════════
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LandRecordRepository _repository;

  AuthBloc(this._repository) : super(const AuthState()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthSessionCheckRequested>(_onSessionCheckRequested);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      // Validate CNIC format
      if (!_isValidCNIC(event.cnic)) {
        emit(state.copyWith(
          isLoading: false,
          error: 'Invalid CNIC format. Please use format: XXXXX-XXXXXXX-X',
        ));
        return;
      }

      // Validate PIN
      if (event.pin.isEmpty || event.pin.length < 4) {
        emit(state.copyWith(
          isLoading: false,
          error: 'PIN must be at least 4 digits',
        ));
        return;
      }

      // Mock authentication (replace with real Supabase auth)
      // In a real app, this would call Supabase auth
      await Future.delayed(const Duration(seconds: 1));

      // Simulate successful login
      final maskedCnic = maskCNIC(event.cnic);
      emit(state.copyWith(
        isAuthenticated: true,
        isLoading: false,
        userCnic: maskedCnic,
        userName: 'Muhammad Ali',
        clearError: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Login failed: ${e.toString()}',
      ));
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      // In a real app, call Supabase signOut()
      await Future.delayed(const Duration(milliseconds: 500));

      emit(const AuthState(
        isAuthenticated: false,
        userCnic: null,
        userName: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        error: 'Logout failed: ${e.toString()}',
      ));
    }
  }

  Future<void> _onSessionCheckRequested(
    AuthSessionCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      // Check if user has active session (in real app, check Supabase)
      await Future.delayed(const Duration(milliseconds: 500));
      // For now, assume no active session
      emit(state.copyWith(isLoading: false, isAuthenticated: false));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Session check failed: ${e.toString()}',
      ));
    }
  }

  bool _isValidCNIC(String cnic) {
    final regex = RegExp(r'^\d{5}-\d{7}-\d{1}$');
    return regex.hasMatch(cnic);
  }
}
