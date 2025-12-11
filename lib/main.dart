import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:test_locale/feature/home/presentation/pages/home.dart';
import 'package:test_locale/feature/language/presentation/bloc/cubit/language_cubit.dart';
import 'package:test_locale/feature/language/presentation/bloc/cubit/language_state.dart';
import 'package:test_locale/l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:(_) => LanguageCubit(),
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Test Locale',
            theme: ThemeData(
              appBarTheme: const AppBarTheme(
                color: Colors.red,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
              colorScheme: .fromSeed(seedColor: Colors.deepPurple),
            ),
            locale: switch(state) {
              LanguageInitialState() => Locale('en'),
              LanguageLoadingState() => Locale('en'),
              LanguageSuccessState() => state.locale,
              LanguageFailureState() => state.error,
            }  as Locale,
            supportedLocales: const [
              Locale('en'),
              Locale('hi'),
              Locale('es'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: Home()
          );
        }
      ),
    );
  }
}