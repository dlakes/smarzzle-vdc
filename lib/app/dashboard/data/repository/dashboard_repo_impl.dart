import 'package:smarzzle_app/app/dashboard/domain/repository/dashboard_repo.dart';
import 'package:smarzzle_app/services/api_client.dart';

class DashboardRepositoryImpl implements DashboardRepository {

  @override
  Future<dynamic> dashboard() async {
    
    final res = await ApiClient().getRequest('/auth/dashboard/summary');
    return res;
  }
  
}