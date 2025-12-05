import 'package:flutter/material.dart';
import 'en.dart';
import 'hi.dart';

abstract class AppLocalizations {
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', ''), // English
    Locale('hi', ''), // Hindi
  ];

  // App
  String get appName;
  String get appTagline;

  // Navigation
  String get knowledgeHub;
  String get community;
  String get profile;
  String get settings;
  String get notifications;

  // Auth
  String get login;
  String get register;
  String get logout;
  String get forgotPassword;
  String get email;
  String get password;
  String get confirmPassword;
  String get fullName;
  String get dontHaveAccount;
  String get alreadyHaveAccount;

  // Knowledge Hub
  String get professions;
  String get learnMore;
  String get hardshipsTheyFace;
  String get howToShowRespect;
  String get searchProfessions;

  // Community
  String get addHero;
  String get localHeroes;
  String get trendingHeroes;
  String get salute;
  String get salutes;
  String get comments;
  String get share;
  String get heroName;
  String get profession;
  String get theirStory;
  String get uploadPhoto;

  // Profile
  String get editProfile;
  String get myContributions;
  String get yourImpact;
  String get postsShared;
  String get salutesGiven;
  String get badgesEarned;

  // Common
  String get submit;
  String get cancel;
  String get save;
  String get delete;
  String get loading;
  String get retry;
  String get close;
  String get ok;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'hi'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    switch (locale.languageCode) {
      case 'hi':
        return AppLocalizationsHi();
      case 'en':
      default:
        return AppLocalizationsEn();
    }
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}