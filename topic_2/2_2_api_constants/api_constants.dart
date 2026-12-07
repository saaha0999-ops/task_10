import 'package:flutter/material.dart';
class ApiConstants {
const ApiConstants._();
static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'https://dev.api.store.ru');
static const String apiKey = String.fromEnvironment('API_KEY', defaultValue: 'dev-key');
static const String products = '/v1/products';
static const String login = '/v1/auth/login';
static const String orders = '/v1/orders';
static String productById(int id) => '$products/$id';
}
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Константы API',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Константы API')), body: ListView(children: [const ListTile(title: Text('baseUrl'), subtitle: Text(ApiConstants.baseUrl)), const ListTile(title: Text('products'), subtitle: Text(ApiConstants.products)), const ListTile(title: Text('login'), subtitle: Text(ApiConstants.login)), ListTile(title: const Text('productById(7)'), subtitle: Text(ApiConstants.productById(7)))])),
);
}
}
