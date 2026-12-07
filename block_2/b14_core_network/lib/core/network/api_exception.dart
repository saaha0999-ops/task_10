class ApiTimeout implements Exception {
const ApiTimeout(this.path);
final String path;
@override
String toString() => 'Таймаут запроса: $path';
}
class ApiFailure implements Exception {
const ApiFailure(this.statusCode, this.path);
final int statusCode;
final String path;
@override
String toString() => 'Ошибка $statusCode: $path';
}
