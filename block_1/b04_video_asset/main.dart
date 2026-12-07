import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: LoginScreen()));
class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});
@override
State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
late final VideoPlayerController _controller;
bool _ready = false;
@override
void initState() {
super.initState();
_controller = VideoPlayerController.asset('assets/video/login_bg.mp4');
_controller.initialize().then((_) async {
await _controller.setLooping(true);
await _controller.setVolume(0);
await _controller.play();
if (mounted) setState(() => _ready = true);
}).catchError((Object error) {
debugPrint('Видео недоступно: $error');
});
}
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Scaffold(
body: Stack(
fit: StackFit.expand,
children: [
if (_ready) FittedBox(fit: BoxFit.cover, child: SizedBox(width: _controller.value.size.width, height: _controller.value.size.height, child: VideoPlayer(_controller))) else const ColoredBox(color: Colors.black87),
Center(
child: Card(
margin: const EdgeInsets.all(24),
child: Padding(
padding: const EdgeInsets.all(16),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
const TextField(decoration: InputDecoration(labelText: 'Логин')),
const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Пароль')),
const SizedBox(height: 12),
FilledButton(onPressed: () {}, child: const Text('Войти')),
],
),
),
),
),
],
),
);
}
}
