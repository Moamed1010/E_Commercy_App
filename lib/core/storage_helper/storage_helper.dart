import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageHelper {
  final storage = const FlutterSecureStorage(
    // ignore: deprecated_member_use
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  Future saveToken(String token) async {
    await storage.write(key: 'token', value: token);
  }

  Future getToken() async {
    return await storage.read(key: 'token');
  } 
  Future removeToken() async {
    await storage.delete(key: 'token');
  }
}
