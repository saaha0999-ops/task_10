import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: SafeAsyncScreen()));
class SafeAsyncScreen extends StatefulWidget {
const SafeAsyncScreen({super.key});
@override
State<SafeAsyncScreen> createState() => _SafeAsyncScreenState();
}
class _SafeAsyncScreenState extends State<SafeAsyncScreen> {
Future<void> _run() async {
await Future<void>.delayed(const Duration(seconds: 1));
if (!mounted) return;
ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Контекст использован после проверки mounted')));
}
@override
Widget build(BuildContext context) {
return Scaffold(body: Center(child: FilledButton(onPressed: _run, child: const Text('Асинхронное действие'))));
}
}
