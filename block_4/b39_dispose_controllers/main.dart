import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: DisposeScreen()));
class DisposeScreen extends StatefulWidget {
const DisposeScreen({super.key});
@override
State<DisposeScreen> createState() => _DisposeScreenState();
}
class _DisposeScreenState extends State<DisposeScreen> with SingleTickerProviderStateMixin {
late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
final StreamController<int> _stream = StreamController<int>();
StreamSubscription<int>? _subscription;
int _last = 0;
@override
void initState() {
super.initState();
_subscription = _stream.stream.listen((value) => setState(() => _last = value));
_stream.add(1);
}
@override
void dispose() {
_subscription?.cancel();
_stream.close();
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Scaffold(body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [RotationTransition(turns: _controller, child: const Icon(Icons.refresh, size: 64)), Text('Последнее значение потока: $_last')])));
}
}
