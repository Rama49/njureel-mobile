import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cardiologist1_event.dart';
part 'cardiologist1_state.dart';

class Cardiologist1Bloc extends Bloc<Cardiologist1Event, Cardiologist1State> {
  Cardiologist1Bloc() : super(Cardiologist1Initial()) {
    on<Cardiologist1Event>((event, emit) {
      // TODO: implement event handler
    });
  }
}
