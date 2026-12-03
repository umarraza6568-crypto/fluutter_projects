import 'dart:math';
import 'package:flutter/material.dart';

import '../model/color_model.dart';

class ColorController {
  Random random = Random();
  final ColorModel model = ColorModel();
  int scaffold = 0;

  List<Color> get colours => model.colours;

  void changeColor() {
    scaffold = random.nextInt(colours.length);
  }
}
