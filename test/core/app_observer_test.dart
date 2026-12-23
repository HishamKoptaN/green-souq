import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/app_observer.dart';

class _CounterCubit extends Cubit<int> {
  _CounterCubit() : super(0);

  void increment() => emit(state + 1);
}

void main() {
  test('observer callbacks run without throwing', () {
    final observer = AppBlocObserver();
    final cubit = _CounterCubit();

    expect(() => observer.onCreate(cubit), returnsNormally);
    expect(
      () => observer.onChange(
        cubit,
        Change(currentState: 0, nextState: 1),
      ),
      returnsNormally,
    );
    expect(
      () => observer.onError(cubit, StateError('boom'), StackTrace.current),
      returnsNormally,
    );
    expect(() => observer.onClose(cubit), returnsNormally);

    cubit.close();
  });

  test('a cubit keeps working while observed', () {
    final observer = AppBlocObserver();
    final cubit = _CounterCubit();
    Bloc.observer = observer;
    addTearDown(() {
      Bloc.observer = AppBlocObserver();
      return cubit.close();
    });

    cubit.increment();
    cubit.increment();

    expect(cubit.state, 2);
  });
}
