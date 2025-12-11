import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_locale/feature/language/presentation/bloc/cubit/language_cubit.dart';



class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      icon: const Icon(Icons.language),
      itemBuilder: (context) {
      return [
        PopupMenuItem(
          value: 'en',
          child: Text('English')),
        PopupMenuItem(
          value: 'hi',
          child: Text("हिंदी")),
        PopupMenuItem(
          value: 'es',
          child:
        Text('Espaniol'))    
      ];
    },
    onSelected:(value) {
      context.read<LanguageCubit>().changeLanguage(locale: Locale(value));
    },
    );
  }
}