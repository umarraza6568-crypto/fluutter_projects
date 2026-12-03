import 'package:flutter_test/flutter_test.dart';
import 'package:practice_1/controller/slider_controller.dart';

void main() {
  test('slider controller returns the current value', () {
    final controller = SliderController();

    controller.setValue(0.42);

    expect(controller.value, 0.42);
  });
}
