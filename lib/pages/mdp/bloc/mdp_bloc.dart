import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'mdp_event.dart';
part 'mdp_state.dart';

class MdpBloc extends Bloc<MdpEvent, MdpState> {
  MdpBloc() : super(MdpInitial()) {
    on<MdpEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
