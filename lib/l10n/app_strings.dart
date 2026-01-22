import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppStrings {
  final Locale locale;
  const AppStrings(this.locale);

  static const supportedLocales = [
    Locale('ro'),
    Locale('en'),
  ];

  static const localizationsDelegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static AppStrings of(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return AppStrings(locale);
  }

  bool get isRo => locale.languageCode == 'ro';

  // General
  String get appTitle => 'TaskMate';
  String get settings => isRo ? 'Setări' : 'Settings';
  String get language => isRo ? 'Limbă' : 'Language';

  // Auth
  String get login => isRo ? 'Autentificare' : 'Login';
  String get register => isRo ? 'Înregistrare' : 'Register';
  String get email => 'Email';
  String get password => isRo ? 'Parolă' : 'Password';
  String get createAccount => isRo ? 'Creează cont' : 'Create account';
  String get noAccount => isRo ? 'Nu ai cont? Creează unul' : "No account? Create one";
  String get logout => isRo ? 'Deconectare' : 'Logout';
  String get fillEmailPass => isRo ? 'Completează email și parolă.' : 'Please enter email and password.';
  String get wrongCreds => isRo ? 'Email sau parolă greșite.' : 'Wrong email or password.';
  String get registerFailed => isRo ? 'Nu s-a putut crea contul.' : 'Could not create account.';

  // Tasks
  String get addTask => isRo ? 'Adaugă task' : 'Add task';
  String get editTask => isRo ? 'Editează task' : 'Edit task';
  String get title => isRo ? 'Titlu' : 'Title';
  String get description => isRo ? 'Descriere' : 'Description';
  String get save => isRo ? 'Salvează' : 'Save';
  String get delete => isRo ? 'Șterge' : 'Delete';
  String get noTasks => isRo ? 'Nu ai task-uri încă. Apasă + ca să adaugi.' : 'No tasks yet. Tap + to add.';
  String get titleRequired => isRo ? 'Titlul este obligatoriu.' : 'Title is required.';
  String get saveFailed => isRo ? 'Eroare la salvare.' : 'Save failed.';

  // Settings
  String get darkMode => isRo ? 'Mod întunecat' : 'Dark mode';
}
