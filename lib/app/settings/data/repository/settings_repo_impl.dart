import 'package:smarzzle_app/app/settings/domain/repository/settings_repo.dart';
import 'package:smarzzle_app/services/api_client.dart';

class SettingsRepositoryImpl implements SettingsRepository {

  Future<dynamic> updatePassword(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest('/auth/profile/change-password',
        {
          "current_password": data['current_password'],
          "new_password": data['new_password']
        },
    );

    return res;
  }

  Future<dynamic> updatePIN(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest('/auth/profile/change-pin',
        {
          "current_pin": data['current_pin'],
          "new_pin": data['new_pin']
        },
    );

    return res;
  }
  
}