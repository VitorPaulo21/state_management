import 'package:flutter_riverpod/legacy.dart';

typedef RiverpodCounterNotifier = StateNotifierProvider<RiverpodCounter, int>;

class RiverpodCounter extends StateNotifier<int> {
  RiverpodCounter() : super(0);

  void increase() => state++;
  void decrease() => state--;
}
