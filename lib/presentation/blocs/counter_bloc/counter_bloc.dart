import 'package:bloc/bloc.dart';
import 'package:state_management/presentation/blocs/counter_bloc/counter_events.dart';
import 'package:state_management/presentation/blocs/counter_bloc/counter_states.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0)) {
    on<IncreaseEvent>(_increase);
    on<DecreaseEvent>(_decrease);
  }

  void _increase(IncreaseEvent event, Emitter<CounterState> emit) {
    emit(CounterState(state.counter + 1));
  }

  void _decrease(DecreaseEvent event, Emitter<CounterState> emit) {
    emit(CounterState(state.counter - 1));
  }
}
