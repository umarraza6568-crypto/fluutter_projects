import 'package:flutter/material.dart';

class TextFieldComponent extends StatelessWidget {
  final String text;
  final BorderRadius borderRadius;
  final BorderSide borderSide;
  final TextStyle hintStyle;
  const TextFieldComponent({
    required this.text,
    required this.borderRadius,
    required this.borderSide,
    required this.hintStyle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: text,
        hintStyle: hintStyle,
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: borderSide,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: borderSide,
        ),
      ),
    );
  }
}
