import 'dart:io';
void main(List<String> args) {
final feature = args.isEmpty ? 'profile' : args.first;
final root = args.length > 1 ? args[1] : 'lib/features';
for (final layer in ['data', 'domain', 'presentation']) {
final dir = Directory('$root/$feature/$layer')..createSync(recursive: true);
File('${dir.path}/.gitkeep').writeAsStringSync('');
print('Создано: ${dir.path}');
}
}
