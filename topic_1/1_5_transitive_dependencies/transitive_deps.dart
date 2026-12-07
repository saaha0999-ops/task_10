import 'dart:convert';
import 'dart:io';
Future<void> main(List<String> args) async {
final target = args.isEmpty ? 'dio' : args.first;
final result = await Process.run('flutter', ['pub', 'deps', '--json'], runInShell: true);
if (result.exitCode != 0) {
stderr.write(result.stderr);
exit(result.exitCode);
}
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
final packages = (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>();
final byName = <String, Map<String, dynamic>>{for (final item in packages) item['name'] as String: item};
final root = byName[data['root']];
final direct = ((root?['dependencies'] as List<dynamic>?) ?? <dynamic>[]).cast<String>().toSet();
final package = byName[target];
if (package == null) {
print('Пакет $target не найден');
return;
}
print('$target ${package['version']} зависит от:');
for (final name in (package['dependencies'] as List<dynamic>).cast<String>()) {
print('  $name ${byName[name]?['version']} ${direct.contains(name) ? '(прямая)' : '(транзитивная)'}');
}
}
