part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  final int count;
  const HomeState({required this.count});
}

final class HomeInitial extends HomeState {
  const HomeInitial() : super(count: 0);
}

final class HomeUpdateState extends HomeState {
  const HomeUpdateState({required super.count});
}