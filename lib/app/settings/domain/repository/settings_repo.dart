abstract class SettingsRepository {

  Future<dynamic> updatePassword(Map<String, dynamic> data);

  Future<dynamic> updatePIN(Map<String, dynamic> data);

}