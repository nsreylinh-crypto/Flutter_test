part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class CounterIncremented extends HomeEvent {}

class CounterDecremented extends HomeEvent {}

class CounterReset extends HomeEvent {}