import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});
@override
State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
int _count = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
body: Center(child: Text('Счёт: $_count')),
floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _count++), child: const Icon(Icons.add)),
);
}
}
void main() {
testWidgets('текст на экране и нажатие кнопки', (tester) async {
await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
expect(find.text('Счёт: 0'), findsOneWidget);
await tester.tap(find.byType(FloatingActionButton));
await tester.pump();
expect(find.text('Счёт: 1'), findsOneWidget);
});
}
