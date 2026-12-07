import 'package:flutter/material.dart';
class ShimmerBox extends StatefulWidget {
const ShimmerBox({super.key, this.width = double.infinity, this.height = 16});
final double width;
final double height;
@override
State<ShimmerBox> createState() => _ShimmerBoxState();
}
class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return AnimatedBuilder(
animation: _controller,
builder: (context, child) => Container(
width: widget.width,
height: widget.height,
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(8),
gradient: LinearGradient(begin: Alignment(-1 + 2 * _controller.value, 0), end: Alignment(1 + 2 * _controller.value, 0), colors: [Colors.grey.shade300, Colors.grey.shade100, Colors.grey.shade300]),
),
),
);
}
}
