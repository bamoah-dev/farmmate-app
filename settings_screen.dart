import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final isTwi = languageProvider.isTwi;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              'Language',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          SwitchListTile(
            title: const Text('Use Twi'),
            subtitle: Text(isTwi ? 'Twi is currently selected' : 'English is currently selected'),
            value: isTwi,
            onChanged: (bool value) {
              context.read<LanguageProvider>().setLanguage(value ? 'tw' : 'en');
            },
          ),
        ],
      ),
    );
  }
}