import 'package:smarzzle_app/app/kyc/domain/repository/kyc_repo.dart';
import 'package:smarzzle_app/services/api_client.dart';

class KycRepositoryImpl implements KycRepository {

  @override
  Future<dynamic> dashboard() async {
    
    final res = await ApiClient().getRequest('/auth/dashboard/summary');
    return res;
  }

  @override
  Future<dynamic> verifyBVN(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/auth/profile/kyc/verify-bvn',
        {
          "bvn": data['bvn']
        },
    );

    return res;
  }

  @override
  Future<dynamic> verifyNIN(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
         '/auth/profile/kyc/verify-nin',
        {
          "nin": data['nin']
        },
    );

    return res;
  }

  @override
  Future<dynamic> finalizeKYC() async {
    
    final res = await ApiClient().postRequest(
         '/auth//profile/kyc/finalize',
        {
        },
    );

    return res;
  }

  
}