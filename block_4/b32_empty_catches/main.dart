import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
void main() {
try {
int.parse('не число');
} catch (error, stackTrace) {
debugPrint('Ошибка разбора числа: $error\n$stackTrace');
}
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(body: Center(child: Text('Исключения логируются')))));
}
