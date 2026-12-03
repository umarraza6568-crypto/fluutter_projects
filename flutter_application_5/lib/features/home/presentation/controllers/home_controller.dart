import 'package:flutter/foundation.dart';
import 'package:flutter_application_5/features/home/domain/entities/counter.dart';

class HomeController extends ChangeNotifier {
  Counter _counter = const Counter(0);

  int get counterValue => _counter.value;

  void incrementCounter() {
    _counter = _counter.increment();
    notifyListeners();
  }
}
