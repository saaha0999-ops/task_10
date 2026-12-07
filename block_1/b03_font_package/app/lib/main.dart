import 'package:flutter/material.dart';
import 'package:ui_fonts/ui_fonts.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Пакет шрифтов',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Пакет шрифтов')), body: const Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Шрифт из пакета ui_fonts', style: UiFonts.regular), Text('Жирное начертание', style: UiFonts.bold)]))),
);
}
}
