import 'dart:io';
import 'request_interceptor.dart';
class TokenInterceptor implements RequestInterceptor {
const TokenInterceptor(this.tokenProvider);
final String? Function() tokenProvider;
@override
void onRequest(HttpClientRequest request) {
final token = tokenProvider();
if (token != null) request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
}
}
