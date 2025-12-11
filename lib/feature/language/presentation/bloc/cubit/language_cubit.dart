



import 'dart:ui';


import 'package:bloc/bloc.dart';
import 'package:test_locale/feature/language/presentation/bloc/cubit/language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageInitialState(locale: Locale('en')));

  void changeLanguage({required Locale locale}) {
    emit(LanguageSuccessState(locale: locale));
  }
}