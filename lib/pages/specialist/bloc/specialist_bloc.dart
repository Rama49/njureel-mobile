import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'specialist_event.dart';
part 'specialist_state.dart';

class SpecialistBloc extends Bloc<SpecialistEvent, SpecialistState> {
  SpecialistBloc() : super(SpecialistInitial()) {
    on<SpecialistEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
