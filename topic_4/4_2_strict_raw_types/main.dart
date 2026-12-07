import 'package:flutter/material.dart';
void main() {
final List<String> items = <String>[];
final Map<String, int> counters = <String, int>{};
items.add('товар');
counters['товар'] = items.length;
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('$items $counters')))));
}
