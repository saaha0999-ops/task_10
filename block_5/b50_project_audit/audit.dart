import 'dart:io';
bool failed = false;
void check(String title, bool ok, [String details = '']) {
print('${ok ? '[OK]  ' : '[FAIL]'} $title${details.isEmpty ? '' : ': $details'}');
if (!ok) failed = true;
}
Future<void> main() async {
final main = File('lib/main.dart');
final codeLines = main.existsSync() ? main.readAsLinesSync().where((line) => line.trim().isNotEmpty && !line.trim().startsWith('//')).length : 9999;
check('main.dart содержит только запуск и инициализацию (не больше 25 строк)', codeLines <= 25, '$codeLines строк');
check('Есть разделение на core и features', Directory('lib/core').existsSync() && Directory('lib/features').existsSync());
final hardcoded = <String>[];
final pattern = RegExp(r'.assets/');
final files = Directory('lib').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.dart') && !file.path.contains('/gen/') && !file.path.endsWith('.gen.dart'));
for (final file in files) {
if (pattern.hasMatch(file.readAsStringSync())) hardcoded.add(file.path);
}
check('Нет захардкоженных строковых путей к ассетам (используйте flutter_gen)', hardcoded.isEmpty, hardcoded.join(', '));
final analyze = await Process.run('flutter', ['analyze'], runInShell: true);
check('flutter analyze не выводит ошибок', analyze.exitCode == 0 && analyze.stdout.toString().contains('No issues found'));
exit(failed ? 1 : 0);
}
