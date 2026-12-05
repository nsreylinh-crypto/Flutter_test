import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    );
  }
}

// 1. The BLoC managing the stream and logic
class CounterBloc {
  int _count = 0;
  final StreamController<int> _controller = StreamController<int>.broadcast();

  // Expose the stream to UI
  Stream<int> get stream => _controller.stream;

  // Increment action
  void increment() {
    _count++;
    _controller.sink.add(_count);
  }

  // Dispose method to close the controller stream
  void dispose() {
    _controller.close();
  }
}

// 2. The StatefulWidget holding and disposing the BLoC
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final _bloc = CounterBloc();

  @override
  void dispose() {
    _bloc.dispose(); // Crucial cleanup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reactive Counter')),
      body: Center(
        child: StreamBuilder<int>(
          stream: _bloc.stream,
          initialData: 0,
          builder: (context, snapshot) => Text(
            '${snapshot.data}',
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bloc.increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}