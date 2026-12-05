import './home/blocs/bloc_counter.dart';
import 'package:flutter/material.dart';

class BlocCounterScreen extends StatefulWidget {
  const BlocCounterScreen({super.key});

  @override
  State<BlocCounterScreen> createState() => _BlocCounterScreenState();
}

class _BlocCounterScreenState extends State<BlocCounterScreen> {
  final _bloc = CounterNativeBloc();

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reactive Counter')),
      body: Center(
        child: StreamBuilder<int>(
          stream: _bloc.stream,
          initialData: 0,
          builder: (context, snapshot) =>
              Text('${snapshot.data}', style: TextStyle(fontSize: 48)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bloc.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
