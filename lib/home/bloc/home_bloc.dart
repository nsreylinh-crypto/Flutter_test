import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<CounterIncremented>((event, emit) {
      emit(HomeUpdateState(count: state.count + 1));
    });

    on<CounterDecremented>((event, emit) {
      emit(HomeUpdateState(count: state.count - 1));
    });

    on<CounterReset>((event, emit) {
      emit(const HomeUpdateState(count: 0));
    });
  }
}