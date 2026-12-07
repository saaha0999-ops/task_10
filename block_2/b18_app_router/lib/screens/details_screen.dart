import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class DetailsScreen extends StatelessWidget {
const DetailsScreen({super.key, required this.id});
final String id;
@override
Widget build(BuildContext context) {
return Scaffold(appBar: AppBar(title: Text('Товар $id'), leading: BackButton(onPressed: () => context.go('/'))), body: Center(child: Text('Карточка товара $id')));
}
}
