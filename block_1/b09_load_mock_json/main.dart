import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
Future<List<Map<String, dynamic>>> loadMock() async {
try {
final raw = await rootBundle.loadString('assets/mock.json');
return (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();
} on FlutterError catch (error) {
debugPrint('Файл не найден в ассетах: $error');
} on FormatException catch (error) {
debugPrint('Некорректный JSON: $error');
} catch (error) {
debugPrint('Неожиданная ошибка: $error');
}
return <Map<String, dynamic>>[];
}
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MockScreen()));
class MockScreen extends StatelessWidget {
const MockScreen({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('mock.json')),
body: FutureBuilder<List<Map<String, dynamic>>>(
future: loadMock(),
builder: (context, snapshot) {
if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
final items = snapshot.data!;
if (items.isEmpty) return const Center(child: Text('Данные не загружены'));
return ListView(children: items.map((item) => ListTile(title: Text('${item['title']}'), trailing: Text('${item['price']} ₽'))).toList());
},
),
);
}
}
