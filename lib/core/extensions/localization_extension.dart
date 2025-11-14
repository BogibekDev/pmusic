import 'package:flutter/cupertino.dart';
import 'package:pmusic/generated/app_localizations.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get localizations => AppLocalizations.of(this)!;
}
