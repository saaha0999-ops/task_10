import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
String greeting() => 'Привет';
Future<void> main() async {
await Future<void>.delayed(Duration.zero);
final number = Random().nextInt(10);
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('${greeting()} $number')))));
SystemChrome.setPreferredOrientations(DeviceOrientation.values);
}
