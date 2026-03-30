abstract class KycRepository {

  Future<dynamic> dashboard();

  Future<dynamic> verifyBVN(Map<String, dynamic> data);

  Future<dynamic> verifyNIN(Map<String, dynamic> data);
  
  Future<dynamic> finalizeKYC();

}