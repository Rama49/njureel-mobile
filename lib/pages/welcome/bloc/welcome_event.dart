part of 'welcome_bloc.dart';

@immutable
abstract class WelcomeEvent {}

class WelcomeLoadEvent extends WelcomeEvent {}

class TabChanged extends WelcomeEvent {
  TabChanged(this.index);
  final int index;
}

class ScrollUpEvent extends WelcomeEvent {}

class ScrollDownEvent extends WelcomeEvent {}
