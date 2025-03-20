import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:njureel/feature/paremsProfil/ParamsProfil.dart';
import 'package:njureel/pages/favoris/Favoris.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';

part 'favoris_event.dart';
part 'favoris_state.dart';

class FavorisBloc extends Bloc<FavorisEvent, FavorisState> {
  FavorisBloc() : super(FavorisInitial()) {
    on<FavorisLoadEvent>((event, emit) {
      emit(
        FavorisLoaded(
          pages: const [
            Welcome(),
            Favoris(),
            Welcome(),
            Paramsprofil(),
          ],
          selectedIndex: 1,
        ),
      );
    });

    // Gestionnaire pour l'événement de changement d'onglet
    on<TabChanged>((event, emit) {
      final currentState = state;
      if (currentState is FavorisLoaded) {
        emit(currentState.copyWith(selectedIndex: event.index));
      }
    });
    on<ScrollUpEvent>((event, emit) {
      final currentState = state;
      if (currentState is FavorisLoaded && !currentState.isNavBarVisible) {
        emit(currentState.copyWith(isNavBarVisible: true));
      }
    });

    on<ScrollDownEvent>((event, emit) {
      final currentState = state;
      if (currentState is FavorisLoaded && currentState.isNavBarVisible) {
        emit(currentState.copyWith(isNavBarVisible: false));
      }
    });
  }
}
