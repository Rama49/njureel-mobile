part of 'favoris_bloc.dart';

@immutable
abstract class FavorisEvent {}

class FavorisLoadEvent extends FavorisEvent {}

class TabChanged extends FavorisEvent {
  TabChanged(this.index);
  final int index;
}

class ScrollUpEvent extends FavorisEvent {}

class ScrollDownEvent extends FavorisEvent {}
