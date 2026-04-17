import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/datasources/remote/supabase_datasource.dart';
import '../../data/repositories/land_record_repository_impl.dart';
import '../../data/repositories/fard_repository_impl.dart';
import '../../data/repositories/payment_repository_impl.dart';
import '../../data/repositories/activity_repository_impl.dart';
import '../../domain/repositories/repositories.dart';

/// Service locator using get_it.
final GetIt sl = GetIt.instance;

/// Initialize all dependencies.
Future<void> initDependencies() async {
  // ── Supabase Client ────────────────────────────────────────
  sl.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  );

  // ── Data Sources ───────────────────────────────────────────
  sl.registerLazySingleton<SupabaseDataSource>(
    () => SupabaseDataSource(sl<SupabaseClient>()),
  );

  // ── Repositories ───────────────────────────────────────────
  sl.registerLazySingleton<LandRecordRepository>(
    () => LandRecordRepositoryImpl(sl<SupabaseDataSource>()),
  );

  sl.registerLazySingleton<FardRepository>(
    () => FardRepositoryImpl(sl<SupabaseDataSource>()),
  );

  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(sl<SupabaseDataSource>()),
  );

  sl.registerLazySingleton<ActivityRepository>(
    () => ActivityRepositoryImpl(sl<SupabaseDataSource>()),
  );
}
