import 'package:flutter/material.dart';

class ButtonIcon extends StatelessWidget {
  final Widget icon;
  const ButtonIcon({required this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: () {}, icon: icon);
  }
}
