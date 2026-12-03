import '../model/counter_model.dart';

class CounterController {
  final CounterModel model = CounterModel();

  int get count => model.count;

  /* int getcount (){
  returh} */

  void add() {
    model.count++;
  }

  void subtract() {
    model.count != 0 ? model.count-- : 0;
  }

  void multiply() {
    model.count = (model.count != 0) ? model.count * 2 : 1;
  }

  void restart() {
    model.count = (model.count != 0) ? model.count * 0 : 0;
  }
}
