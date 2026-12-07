import 'package:flutter/material.dart';
Future<bool?> showAppDialog(BuildContext context, {required String title, required String message}) {
return showDialog<bool>(
context: context,
builder: (context) => AlertDialog(
title: Text(title),
content: Text(message),
actions: [
TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Отмена')),
FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Да')),
],
),
);
}
