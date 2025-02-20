import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'mdp_verifie_event.dart';
part 'mdp_verifie_state.dart';

class MdpVerifieBloc extends Bloc<MdpVerifieEvent, MdpVerifieState> {
  MdpVerifieBloc() : super(MdpVerifieInitial()) {
    on<MdpVerifieEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
