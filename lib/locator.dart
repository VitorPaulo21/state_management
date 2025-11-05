import 'package:get/instance_manager.dart';
import 'package:state_management/presentation/blocs/counter_bloc/counter_bloc.dart';
import 'package:state_management/presentation/controllers/counter_controller.dart';
import 'package:state_management/presentation/providers/riverpod_counter.dart';
import 'package:state_management/presentation/store/counter_store.dart';

final sl = Get;

void setupLocator() {
  sl.put<RiverpodCounterNotifier>(
    RiverpodCounterNotifier((ref) => RiverpodCounter()),
  );
  sl.put<CounterBloc>(CounterBloc());
  sl.put(CounterController());
  sl.put<CounterStore>(CounterStore());
}
