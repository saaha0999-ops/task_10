import 'dart:io';
void main() {
final feature = RegExp(r'lib/features/([a-z_]+)/');
final import = RegExp(r'import\s+.package:[a-z_0-9]+/features/([a-z_]+)/');
final relative = RegExp(r'import\s+.(?:\.\./)+([a-z_]+)/');
final edges = <String>{};
final files = Directory('lib').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.dart'));
for (final file in files) {
final from = feature.firstMatch(file.path.replaceAll('\\', '/'))?.group(1) ?? 'core';
for (final line in file.readAsLinesSync()) {
final target = import.firstMatch(line)?.group(1) ?? relative.firstMatch(line)?.group(1);
if (target != null && target != from) edges.add('"$from" -> "$target";');
}
}
File('modules.dot').writeAsStringSync('digraph modules {\nrankdir=LR;\n${edges.join('\n')}\n}\n');
print('Связей между модулями: ${edges.length}, записан modules.dot');
}
