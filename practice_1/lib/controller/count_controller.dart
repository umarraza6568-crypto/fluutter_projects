import 'package:flutter/foundation.dart';

class CountController with ChangeNotifier {
  int _count = 60;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
  void decreement()
  {
    _count--;
    notifyListeners();
  }
}
