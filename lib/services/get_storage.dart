import 'package:get_storage/get_storage.dart';

Future<String> getAuthToken() async {
  GetStorage box = GetStorage();
  String? token = await box.read("token");
  return token!;
}

void storeData(key, data) {
  final box = GetStorage();
  box.write(key, data);
}

Future<String> retrieveData(key) {
  final box = GetStorage();
  return box.read(key);
}
