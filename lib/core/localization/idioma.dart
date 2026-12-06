import 'package:flutter/material.dart';

extension Traduccion on BuildContext {
  String tr(String espanol, String ingles) {
    return Localizations.localeOf(this).languageCode == 'en'
        ? ingles
        : espanol;
  }
}