import '../entities/entities.dart';

/// Abstract repository contract for Fard requests.
abstract class FardRepository {
  Future<FardRequest> submitFardRequest(FardRequest request);
  Future<List<FardRequest>> getUserFardRequests(String userId);
  Stream<List<FardRequest>> watchFardRequests(String userId);
  Future<List<String>> getProvinces();
  Future<List<String>> getDistricts(String province);
  Future<List<String>> getTehsils(String district);
  Future<List<String>> getMauzas(String tehsil);
}
