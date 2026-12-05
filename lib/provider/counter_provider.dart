import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  // 1. Private variable holds the state
  int _count = 0;

  // 2. Getter allows UI to read the state safely
  int get count => _count;

  // 3. Methods modify the state
  void increment() {
    _count++;
    notifyListeners(); // 4. Notify UI to rebuild!
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}