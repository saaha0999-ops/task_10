import 'package:flutter/material.dart';
void main() {
// ignore: avoid_print
print('Разовая отладочная печать при запуске');
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(body: Center(child: Text('Правило отключено для одной строки')))));
}
