import 'dart:io';
abstract class RequestInterceptor {
void onRequest(HttpClientRequest request);
}
