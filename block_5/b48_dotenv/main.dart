import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
Future<void> main() async {
await dotenv.load(fileName: '.env');
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: EnvScreen()));
}
class EnvScreen extends StatelessWidget {
const EnvScreen({super.key});
@override
Widget build(BuildContext context) {
final key = dotenv.env['API_KEY'] ?? 'не задан';
final url = dotenv.env['BASE_URL'] ?? 'не задан';
return Scaffold(appBar: AppBar(title: const Text('.env')), body: Center(child: Text('API_KEY: $key\nBASE_URL: $url', textAlign: TextAlign.center)));
}
}
