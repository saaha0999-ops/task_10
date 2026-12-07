import 'package:flutter/material.dart';
class ProductTile extends StatelessWidget {
const ProductTile({super.key, required this.title, required this.price});
final String title;
final double price;
@override
Widget build(BuildContext context) {
return ListTile(leading: const Icon(Icons.shopping_bag), title: Text(title), trailing: Text('${price.toStringAsFixed(0)} ₽'));
}
}
class CatalogPage extends StatelessWidget {
const CatalogPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Каталог')),
body: ListView(children: const [ProductTile(title: 'Наушники', price: 4990), ProductTile(title: 'Клавиатура', price: 3590), ProductTile(title: 'Мышь', price: 1290)]),
);
}
}
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: CatalogPage()));
