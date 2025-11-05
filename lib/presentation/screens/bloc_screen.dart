import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:state_management/locator.dart';
import 'package:state_management/presentation/blocs/counter_bloc/counter_bloc.dart';
import 'package:state_management/presentation/blocs/counter_bloc/counter_events.dart';
import 'package:state_management/presentation/blocs/counter_bloc/counter_states.dart';
import 'package:state_management/presentation/widgets/main_counter.dart';

class BlocScreen extends StatelessWidget {
  const BlocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CounterBloc counterBloc = sl.find();
    return BlocBuilder<CounterBloc, CounterState>(
      bloc: counterBloc,
      builder: (context, state) {
        return MainCounter(
          title: "BLoC Counter",
          counter: state.counter,
          incrementCounter: () {
            counterBloc.add(IncreaseEvent());
          },
          decrementCounter: () {
            counterBloc.add(DecreaseEvent());
          },
        );
      },
    );
  }
}
