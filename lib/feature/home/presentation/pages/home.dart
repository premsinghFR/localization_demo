import 'package:flutter/material.dart';
import 'package:test_locale/feature/language/presentation/pages/Language_selector.dart';
import 'package:test_locale/l10n/app_localizations.dart';



class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: const [
          LanguageSelector(),
        ],
      ),
      body: Center(child: Text("Hello ${locale.appTitle}")),
    );
  }
}