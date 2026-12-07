import 'package:flutter/material.dart';
List<int> sortedCopy(final List<int> input) => [...input]..sort();
int clampPositive(final int value) {
final result = value < 0 ? 0 : value;
return result;
}
void main() {
final source = <int>[3, 1, 2];
final result = sortedCopy(source);
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('Исходный: $source\nОтсортированный: $result\n${clampPositive(-5)}')))));
}
