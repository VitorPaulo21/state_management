import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:state_management/presentation/controllers/counter_controller.dart';
import 'package:state_management/presentation/widgets/main_counter.dart';

class GetxScreen extends GetWidget<CounterController> {
  const GetxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return controller.obx((state) {
      return MainCounter(
        title: "GetX Counter",
        counter: state ?? 0,
        incrementCounter: controller.increase,
        decrementCounter: controller.decrease,
      );
    });
  }
}
