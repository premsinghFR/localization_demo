



import 'dart:ui';

sealed class LanguageState {}

class LanguageInitialState extends LanguageState {
  final Locale locale;
  LanguageInitialState({required this.locale});
}

class LanguageLoadingState extends LanguageState {}

class LanguageSuccessState extends LanguageState {
  Locale locale;
  LanguageSuccessState({required this.locale});
}

class LanguageFailureState extends LanguageState {
  String error;
  LanguageFailureState({required this.error});
}