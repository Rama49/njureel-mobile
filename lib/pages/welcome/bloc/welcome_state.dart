
part of 'welcome_bloc.dart';

@immutable
abstract class WelcomeState {}

class WelcomeInitial extends WelcomeState {}

class WelcomeLoaded extends WelcomeState {
  WelcomeLoaded({
    required this.pages,
    required this.selectedIndex,
    this.isNavBarVisible = true,  // Added visibility property
  });

  final List<Widget> pages;
  final int selectedIndex;
  final bool isNavBarVisible;

  // Copy with visibility update
  WelcomeLoaded copyWith({int? selectedIndex, bool? isNavBarVisible}) {
    return WelcomeLoaded(
      pages: pages,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isNavBarVisible: isNavBarVisible ?? this.isNavBarVisible,
    );
  }
}



class WelcomeError extends WelcomeState {
  WelcomeError({required this.error});
  final Object error;
}

class Pages {
  Pages({required this.page});
  final Widget page;
}
