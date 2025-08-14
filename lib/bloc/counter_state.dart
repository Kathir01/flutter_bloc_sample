part of 'counter_bloc.dart';

@immutable
sealed class CounterState {
  final int counter;

  const CounterState({required this.counter});
}

final class CounterInitial extends CounterState {
  const CounterInitial() : super(counter: 0);
}

final class CounterUpdated extends CounterState {
  const CounterUpdated({required super.counter});
}

final class CounterError extends CounterState {
  const CounterError({required super.counter});
  final String message = 'Cannot increment above maximum limit (10).';
}
