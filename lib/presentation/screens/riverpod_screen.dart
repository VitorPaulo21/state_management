import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:state_management/locator.dart';
import 'package:state_management/presentation/providers/riverpod_counter.dart';
import 'package:state_management/presentation/widgets/main_counter.dart';

class RiverpodScreen extends ConsumerWidget {
  const RiverpodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final RiverpodCounterNotifier riverpodCounter = sl.find();
    final counter = ref.watch(riverpodCounter);
    final controller = ref.read(riverpodCounter.notifier);

    return MainCounter(
      title: "Riverpod Counter",
      counter: counter,
      incrementCounter: controller.increase,
      decrementCounter: controller.decrease,
    );
  }
}
