import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: ClickSoundScreen()));
class ClickSoundScreen extends StatefulWidget {
const ClickSoundScreen({super.key});
@override
State<ClickSoundScreen> createState() => _ClickSoundScreenState();
}
class _ClickSoundScreenState extends State<ClickSoundScreen> {
final AudioPlayer _player = AudioPlayer();
@override
void dispose() {
_player.dispose();
super.dispose();
}
Future<void> _click() async {
try {
await _player.play(AssetSource('audio/click.mp3'));
} catch (error) {
debugPrint('Не удалось воспроизвести звук: $error');
}
}
@override
Widget build(BuildContext context) {
return Scaffold(appBar: AppBar(title: const Text('Звук нажатия')), body: Center(child: FilledButton(onPressed: _click, child: const Text('Нажми меня'))));
}
}
