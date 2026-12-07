import 'package:flutter/material.dart';
class AppFlavor {
const AppFlavor({required this.name, required this.title});
final String name;
final String title;
static const dev = AppFlavor(name: 'dev', title: 'Store DEV');
static const prod = AppFlavor(name: 'prod', title: 'Store');
}
void runStore(AppFlavor flavor) {
WidgetsFlutterBinding.ensureInitialized();
runApp(StoreApp(flavor: flavor));
}
class StoreApp extends StatelessWidget {
const StoreApp({super.key, required this.flavor});
final AppFlavor flavor;
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: flavor.title,
home: Scaffold(appBar: AppBar(title: Text(flavor.title)), body: Center(child: Text('Окружение: ${flavor.name}'))),
);
}
}
