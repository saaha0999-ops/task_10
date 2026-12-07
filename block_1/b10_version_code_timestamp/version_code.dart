void main() {
final code = DateTime.now().millisecondsSinceEpoch ~/ 60000;
const limit = 2100000000;
if (code > limit) {
print('versionCode $code превышает допустимый максимум $limit');
return;
}
print('versionCode по времени: $code');
print('Команда: flutter build appbundle --build-number=$code');
}
