import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  static Future<void> saveToken(String token) async {
    await _secureStorage.write(key: "jwt", value: token);
  }

  static Future<String?> getToken() async {
    return await _secureStorage.read(key: "jwt");
  }

  static Future<void> clearToken() async {
    await _secureStorage.delete(key: "jwt");
  }
}
