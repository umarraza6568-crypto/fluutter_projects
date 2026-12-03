import 'package:flutter/material.dart';

class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {

  String selectedLanguage = 'English';

  List<String> languages = [
    'English',
    'Urdu',
    'Hindi',
    'French',
    'Arabic',
    'Russian',
    'Spanish',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: DropdownButtonFormField(
        value: selectedLanguage,
        decoration: const InputDecoration(
          labelText: "Select language",
          border: OutlineInputBorder(),
        ),
        items: languages.map((String lang) {
          return DropdownMenuItem(
            value: lang,
            child: Text(lang),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            selectedLanguage = value!;
          });
        },
      ),
    );
  }
}