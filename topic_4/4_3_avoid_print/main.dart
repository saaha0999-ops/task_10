import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
void logInfo(String message) => debugPrint('[INFO] $message');
void logError(String message, Object error) => debugPrint('[ERROR] $message: $error');
void main() {
logInfo('Приложение запущено');
runApp(const MaterialApp(home: Scaffold(body: Center(child: Text('Логирование через debugPrint')))));
}
