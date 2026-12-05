import 'dart:async';

class CounterNativeBloc {
  int _count = 0;
  final _controller = StreamController<int>();
  Stream<int> get stream => _controller.stream;

  void increment() {
    _count++;
    _controller.sink.add(_count);
  }

  void decrement() {
    _count--;
    _controller.sink.add(_count);
  }

  void reset() {
    _count = 0;
    _controller.sink.add(_count);
  }

  void dispose() => _controller.close();
}