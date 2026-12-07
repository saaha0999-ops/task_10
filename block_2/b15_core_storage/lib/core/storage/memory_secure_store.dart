import 'secure_store.dart';
class MemorySecureStore implements SecureStore {
final Map<String, String> _data = <String, String>{};
@override
Future<void> write(String key, String value) async {
_data[key] = value;
}
@override
Future<String?> read(String key) async => _data[key];
@override
Future<void> delete(String key) async {
_data.remove(key);
}
}
