import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final LinearGradient? gradient;
  final Color? color;
  final double borderRadius;
  final TextStyle style;
  const ButtonComponent({
    required this.height,
    required this.width,
    required this.text,
    required this.color,
    required this.borderRadius,
    required this.style,
    required this.gradient,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: gradient,
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      height: height,
      width: width,
      child: Text(text, style: style, textAlign: TextAlign.center),
    );
  }
}
