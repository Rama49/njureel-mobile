import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:njureel/feature/paremsProfil/ParamsProfil.dart';
import 'package:njureel/pages/favoris/Favoris.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';


part 'welcome_event.dart';
part 'welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  WelcomeBloc() : super(WelcomeInitial()) {
    on<WelcomeLoadEvent>((event, emit) {
      emit(
        WelcomeLoaded(
          pages: const [
            Welcome(),
            Favoris(),
            Welcome(),
            Paramsprofil(),
          ],
          selectedIndex: 0,
        ),
      );
    });

    // Gestionnaire pour l'événement de changement d'onglet
    on<TabChanged>((event, emit) {
      final currentState = state;
      if (currentState is WelcomeLoaded) {
        emit(currentState.copyWith(selectedIndex: event.index));
      }
    });
    on<ScrollUpEvent>((event, emit) {
      final currentState = state;
      if (currentState is WelcomeLoaded && !currentState.isNavBarVisible) {
        emit(currentState.copyWith(isNavBarVisible: true));
      }
    });

    on<ScrollDownEvent>((event, emit) {
      final currentState = state;
      if (currentState is WelcomeLoaded && currentState.isNavBarVisible) {
        emit(currentState.copyWith(isNavBarVisible: false));
      }
    });
  }
}
