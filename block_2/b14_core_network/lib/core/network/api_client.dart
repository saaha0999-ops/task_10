import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'api_exception.dart';
import 'request_interceptor.dart';
class ApiClient {
ApiClient({required this.baseUrl, this.timeout = const Duration(seconds: 10), List<RequestInterceptor>? interceptors}) : interceptors = interceptors ?? <RequestInterceptor>[];
final String baseUrl;
final Duration timeout;
final List<RequestInterceptor> interceptors;
Future<String> get(String path) async {
final client = HttpClient()..connectionTimeout = timeout;
try {
final request = await client.getUrl(Uri.parse('$baseUrl$path')).timeout(timeout);
for (final interceptor in interceptors) {
interceptor.onRequest(request);
}
final response = await request.close().timeout(timeout);
if (response.statusCode >= 400) throw ApiFailure(response.statusCode, path);
return await response.transform(utf8.decoder).join();
} on TimeoutException {
throw ApiTimeout(path);
} finally {
client.close(force: true);
}
}
}
