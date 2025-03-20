
part of 'favoris_bloc.dart';

@immutable
abstract class FavorisState {}

class FavorisInitial extends FavorisState {}

class FavorisLoaded extends FavorisState {
  FavorisLoaded({
    required this.pages,
    required this.selectedIndex,
    this.isNavBarVisible = true,  // Added visibility property
  });

  final List<Widget> pages;
  final int selectedIndex;
  final bool isNavBarVisible;

  // Copy with visibility update
  FavorisLoaded copyWith({int? selectedIndex, bool? isNavBarVisible}) {
    return FavorisLoaded(
      pages: pages,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isNavBarVisible: isNavBarVisible ?? this.isNavBarVisible,
    );
  }
}



class WelcomeError extends FavorisState {
  WelcomeError({required this.error});
  final Object error;
}

class Pages {
  Pages({required this.page});
  final Widget page;
}
