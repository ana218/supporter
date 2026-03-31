import 'package:flutter/material.dart';

class CustomIconWigdet extends StatelessWidget {
  const CustomIconWigdet({
    super.key,
    required this.icon,
    required this.color,
    this.size,
  });
  final IconData? icon;
  final Color? color;
  final double? size;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      // radius: 22,
      backgroundColor: color?.withOpacity(0.15),
      child: Icon(icon, color: color, size: size ?? 18),
    );
  }
}
