import 'package:flutter/material.dart';
class ProductPage extends StatelessWidget {
const ProductPage({super.key});
@override
Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Файл назван в snake_case')));
}
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: ProductPage()));
