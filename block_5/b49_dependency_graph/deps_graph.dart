import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final result = await Process.run('flutter', ['pub', 'deps', '--json'], runInShell: true);
if (result.exitCode != 0) {
stderr.write(result.stderr);
exit(result.exitCode);
}
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
final buffer = StringBuffer('digraph deps {\nrankdir=LR;\nnode [shape=box];\n');
for (final package in (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
for (final dependency in (package['dependencies'] as List<dynamic>).cast<String>()) {
buffer.writeln('"${package['name']}" -> "$dependency";');
}
}
buffer.writeln('}');
File('deps.dot').writeAsStringSync(buffer.toString());
print('Записан deps.dot');
}
