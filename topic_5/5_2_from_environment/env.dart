import 'package:flutter/material.dart';
class Env {
const Env._();
static const String apiKey = String.fromEnvironment('API_KEY', defaultValue: 'dev-key');
static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'https://dev.api.store.ru');
}
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Параметры сборки',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Параметры сборки')), body: Center(child: Text('API_KEY: ${Env.apiKey}\nBASE_URL: ${Env.baseUrl}', textAlign: TextAlign.center))),
);
}
}
