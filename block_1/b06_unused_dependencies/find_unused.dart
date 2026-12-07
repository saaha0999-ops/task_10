import 'dart:io';
void main() {
final deps = <String>[];
var section = '';
for (final line in File('pubspec.yaml').readAsLinesSync()) {
if (RegExp(r'^[a-z_]+:').hasMatch(line)) {
section = line.split(':').first;
continue;
}
final match = RegExp(r'^  ([a-z0-9_]+):').firstMatch(line);
if (match != null && section == 'dependencies') deps.add(match.group(1)!);
}
final used = <String>{};
final pattern = RegExp(r'import\s+.package:([a-z0-9_]+)/');
final files = Directory('lib').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.dart'));
for (final file in files) {
for (final match in pattern.allMatches(file.readAsStringSync())) {
used.add(match.group(1)!);
}
}
final unused = deps.where((name) => name != 'flutter' && name != 'cupertino_icons' && !used.contains(name)).toList();
print('Объявлено зависимостей: ${deps.length}, используется: ${used.length}');
if (unused.isEmpty) {
print('Неиспользуемых зависимостей нет');
} else {
print('Не используются: ${unused.join(', ')}');
print('Удалить: flutter pub remove ${unused.join(' ')}');
}
}
