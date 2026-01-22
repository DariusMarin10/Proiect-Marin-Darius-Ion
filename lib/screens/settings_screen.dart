import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';
import '../l10n/app_strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<SettingsProvider>();
    final t = AppStrings.of(context);
    final current = Locale(s.locale.languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(t.settings)),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(t.darkMode),
            value: s.darkMode,
            onChanged: (v) => s.setDarkMode(v),
          ),
          const Divider(),
          ListTile(
            title: Text('${t.language} / Language'),
            trailing: DropdownButton<Locale>(
              value: current,
              onChanged: (value) {
                if (value != null) s.setLocale(value);
              },
              items: const [
                DropdownMenuItem(value: Locale('ro'), child: Text('Română')),
                DropdownMenuItem(value: Locale('en'), child: Text('English')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
