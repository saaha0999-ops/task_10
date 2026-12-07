import 'package:flutter/material.dart';
class AppTheme {
const AppTheme._();
static ThemeData light() => ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), useMaterial3: true);
static ThemeData dark() => ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark), useMaterial3: true);
}
void main() => runApp(const ThemeApp());
class ThemeApp extends StatelessWidget {
const ThemeApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
theme: AppTheme.light(),
darkTheme: AppTheme.dark(),
themeMode: ThemeMode.system,
home: Scaffold(
appBar: AppBar(title: const Text('AppTheme')),
body: Center(child: FilledButton(onPressed: () {}, child: const Text('Тема следует за системой'))),
),
);
}
}
