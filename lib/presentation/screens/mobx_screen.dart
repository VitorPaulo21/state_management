import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:state_management/locator.dart';
import 'package:state_management/presentation/store/counter_store.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:state_management/presentation/widgets/main_counter.dart';

class MobxScreen extends StatelessWidget {
  const MobxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CounterStore store = sl.find();

    return Observer(
      builder: (context) {
        return MainCounter(
          title: "GetX Counter",
          counter: store.counter,
          incrementCounter: store.increase,
          decrementCounter: store.decrease,
        );
      },
    );
  }
}
