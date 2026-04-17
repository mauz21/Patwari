import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/remote/supabase_datasource.dart';
import '../models/models.dart';

/// Implementation of FardRepository backed by Supabase.
class FardRepositoryImpl implements FardRepository {
  final SupabaseDataSource _dataSource;

  FardRepositoryImpl(this._dataSource);

  @override
  Future<FardRequest> submitFardRequest(FardRequest request) {
    final model = FardRequestModel(
      id: request.id,
      userId: request.userId,
      khasraNo: request.khasraNo,
      province: request.province,
      district: request.district,
      tehsil: request.tehsil,
      mauza: request.mauza,
      status: request.status,
      processingFee: request.processingFee,
      verificationFee: request.verificationFee,
      serviceCharges: request.serviceCharges,
      totalFee: request.totalFee,
      createdAt: request.createdAt,
    );
    return _dataSource.submitFardRequest(model.toJson());
  }

  @override
  Future<List<FardRequest>> getUserFardRequests(String userId) =>
      _dataSource.getUserFardRequests(userId);

  @override
  Stream<List<FardRequest>> watchFardRequests(String userId) =>
      _dataSource.watchFardRequests(userId);

  @override
  Future<List<String>> getProvinces() => _dataSource.getProvinces();

  @override
  Future<List<String>> getDistricts(String province) =>
      _dataSource.getDistricts(province);

  @override
  Future<List<String>> getTehsils(String district) =>
      _dataSource.getTehsils(district);

  @override
  Future<List<String>> getMauzas(String tehsil) =>
      _dataSource.getMauzas(tehsil);
}
