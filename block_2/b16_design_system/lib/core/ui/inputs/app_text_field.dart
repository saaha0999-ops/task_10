import 'package:flutter/material.dart';
class AppTextField extends StatelessWidget {
const AppTextField({super.key, required this.label, this.controller, this.obscure = false});
final String label;
final TextEditingController? controller;
final bool obscure;
@override
Widget build(BuildContext context) {
return TextField(controller: controller, obscureText: obscure, decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()));
}
}
