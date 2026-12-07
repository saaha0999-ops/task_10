import 'package:flutter/material.dart';
import 'package:core_kit/core_kit.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'core_kit',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('core_kit')), body: Center(child: Text('${greet('студент')}\n${PriceFormatter.rub(1999.5)}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 24)))),
);
}
}
