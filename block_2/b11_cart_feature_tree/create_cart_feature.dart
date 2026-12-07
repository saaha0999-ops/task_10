import 'dart:io';
const Map<String, List<String>> layers = {
'data': ['datasources', 'models', 'repositories'],
'domain': ['entities', 'repositories', 'usecases'],
'presentation': ['pages', 'widgets', 'bloc'],
};
void main() {
const root = 'lib/features/cart';
layers.forEach((layer, folders) {
for (final folder in folders) {
final dir = Directory('$root/$layer/$folder')..createSync(recursive: true);
File('${dir.path}/.gitkeep').writeAsStringSync('');
}
});
final created = Directory(root).listSync(recursive: true).whereType<Directory>().map((dir) => dir.path).toList()..sort();
created.forEach(print);
}
