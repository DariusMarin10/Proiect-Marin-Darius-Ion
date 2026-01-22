import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/task_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/auth_gate.dart';
import 'l10n/app_strings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()), 
        ChangeNotifierProvider(create: (_) => SettingsProvider()..load()),
      ],
      child: const TaskMateApp(),
    ),
  );
}

class TaskMateApp extends StatelessWidget {
  const TaskMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, s, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'TaskMate',
          theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
          darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
          themeMode: s.darkMode ? ThemeMode.dark : ThemeMode.light,

          // IMPORTANT pentru schimbarea limbii
          locale: Locale(s.locale.languageCode),
          supportedLocales: AppStrings.supportedLocales,
          localizationsDelegates: AppStrings.localizationsDelegates,

          home: const AuthGate(),
        );
      },
    );
  }
}
