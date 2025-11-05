import 'package:get/get.dart';

class CounterController extends GetxController with StateMixin<int> {
  CounterController() {
    change(0, status: RxStatus.success());
  }

  void increase() {
    change(state! + 1, status: RxStatus.success());
  }

  void decrease() {
    change(state! - 1, status: RxStatus.success());
  }
}
