import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/models.dart';

/// Remote data source powered by Supabase.
class SupabaseDataSource {
  final SupabaseClient _client;

  SupabaseDataSource(this._client);

  // ── Land Records ────────────────────────────────────────────

  Future<List<LandRecordModel>> searchRecords(String query) async {
    final response = await _client
        .from('land_records')
        .select()
        .or('khasra_no.ilike.%${query}%,khewat_no.ilike.%${query}%,owner_cnic_masked.ilike.%${query}%,owner_name.ilike.%${query}%')
        .order('created_at', ascending: false)
        .limit(20);

    return (response as List).cast<Map<String, dynamic>>().map((e) => LandRecordModel.fromJson(e)).toList();
  }

  Future<LandRecordModel> getRecordById(String id) async {
    final response =
        await _client.from('land_records').select().eq('id', id).single();
    return LandRecordModel.fromJson(response);
  }

  Future<List<LandRecordModel>> getRecentRecords() async {
    final response = await _client
        .from('land_records')
        .select()
        .order('created_at', ascending: false)
        .limit(10);

    return (response as List).cast<Map<String, dynamic>>().map((e) => LandRecordModel.fromJson(e)).toList();
  }

  Stream<List<LandRecordModel>> watchRecords() {
    return _client
        .from('land_records')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .limit(20)
        .map((data) =>
            data.map((e) => LandRecordModel.fromJson(e)).toList());
  }

  // ── Fard Requests ───────────────────────────────────────────

  Future<FardRequestModel> submitFardRequest(
      Map<String, dynamic> data) async {
    final response = await _client
        .from('fard_requests')
        .insert(data)
        .select()
        .single();
    return FardRequestModel.fromJson(response);
  }

  Future<List<FardRequestModel>> getUserFardRequests(String userId) async {
    final response = await _client
        .from('fard_requests')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List).cast<Map<String, dynamic>>().map((e) => FardRequestModel.fromJson(e)).toList();
  }

  Stream<List<FardRequestModel>> watchFardRequests(String userId) {
    return _client
        .from('fard_requests')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .map((data) =>
            data.map((e) => FardRequestModel.fromJson(e)).toList());
  }

  // ── Transactions ────────────────────────────────────────────

  Future<List<PaymentTransactionModel>> getTransactions(
      String userId) async {
    final response = await _client
        .from('transactions')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List).cast<Map<String, dynamic>>().map((e) => PaymentTransactionModel.fromJson(e)).toList();
  }

  // ── Activity Feed ───────────────────────────────────────────

  Future<List<ActivityItemModel>> getRecentActivity(String userId) async {
    final response = await _client
        .from('activity_feed')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(10);

    return (response as List).cast<Map<String, dynamic>>().map((e) => ActivityItemModel.fromJson(e)).toList();
  }

  Stream<List<ActivityItemModel>> watchActivity(String userId) {
    return _client
        .from('activity_feed')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(10)
        .map((data) =>
            data.map((e) => ActivityItemModel.fromJson(e)).toList());
  }

  // ── Location Cascading Data ─────────────────────────────────

  Future<List<String>> getProvinces() async {
    // Using static data for Pakistani provinces
    return ['Punjab', 'Sindh', 'KPK', 'Balochistan'];
  }

  Future<List<String>> getDistricts(String province) async {
    final districtMap = {
      'Punjab': [
        'Lahore', 'Faisalabad', 'Rawalpindi', 'Multan', 'Gujranwala',
        'Sialkot', 'Sahiwal', 'Bahawalpur', 'Sargodha', 'Jhelum',
        'Gujrat', 'Kasur', 'Sheikhupura', 'Okara', 'Rahim Yar Khan',
      ],
      'Sindh': [
        'Karachi', 'Hyderabad', 'Sukkur', 'Larkana', 'Nawabshah',
        'Mirpurkhas', 'Thatta', 'Badin', 'Dadu', 'Jacobabad',
      ],
      'KPK': [
        'Peshawar', 'Mardan', 'Abbottabad', 'Swat', 'Mansehra',
        'Kohat', 'Bannu', 'Dera Ismail Khan', 'Chitral', 'Haripur',
      ],
      'Balochistan': [
        'Quetta', 'Turbat', 'Khuzdar', 'Gwadar', 'Chaman',
        'Hub', 'Sibi', 'Zhob', 'Loralai', 'Pishin',
      ],
    };
    return districtMap[province] ?? [];
  }

  Future<List<String>> getTehsils(String district) async {
    final tehsilMap = {
      'Lahore': ['Lahore City', 'Lahore Cantt', 'Model Town', 'Shalimar'],
      'Faisalabad': ['Faisalabad City', 'Faisalabad Saddar', 'Jaranwala', 'Tandlianwala'],
      'Rawalpindi': ['Rawalpindi', 'Gujar Khan', 'Taxila', 'Kahuta', 'Murree'],
      'Multan': ['Multan City', 'Multan Saddar', 'Shujabad', 'Jalalpur Pirwala'],
      'Karachi': ['Karachi East', 'Karachi West', 'Karachi South', 'Karachi Central', 'Malir'],
      'Peshawar': ['Peshawar', 'Shah Alam', 'Badaber', 'Chamkani'],
      'Quetta': ['Quetta City', 'Quetta Saddar', 'Panjpai'],
    };
    return tehsilMap[district] ?? ['${district} City', '${district} Saddar'];
  }

  Future<List<String>> getMauzas(String tehsil) async {
    final mauzaMap = {
      'Lahore City': ['Mouza Kahna', 'Mouza Kot Lakhpat', 'Mouza Ichhra', 'Mouza Baghbanpura'],
      'Lahore Cantt': ['Mouza Walton', 'Mouza Cavalry Ground', 'Mouza Garden Town'],
      'Model Town': ['Mouza Model Town', 'Mouza Faisal Town', 'Mouza Township'],
      'Rawalpindi': ['Mouza Dhok Khabba', 'Mouza Dhok Rata', 'Mouza Pirwadhai'],
      'Multan City': ['Mouza Mumtazabad', 'Mouza Gulgasht', 'Mouza Shah Rukn-e-Alam'],
    };
    return mauzaMap[tehsil] ?? ['Mouza ${tehsil} A', 'Mouza ${tehsil} B'];
  }
}
