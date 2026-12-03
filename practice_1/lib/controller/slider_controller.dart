import 'package:flutter/foundation.dart';

class SliderController with ChangeNotifier {
  double _value = 1.0;

  double get value => _value;

  void setValue(double newValue) {
    if (_value == newValue) return;
    _value = newValue;
    notifyListeners();
  }
}
