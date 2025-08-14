import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterInitial()) {
    on<IncrementCounter>((event, emit) {
      if (state.counter >= 10) {
        emit(CounterError(counter: state.counter));
        return;
      }
      emit(CounterUpdated(counter: state.counter + 1));
    });

    on<DecrementCounter>((event, emit) {
      emit(CounterUpdated(counter: state.counter - 1));
    });
  }
}
