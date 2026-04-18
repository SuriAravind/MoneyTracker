import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../utils/app_strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<ThemeProvider>(
          builder: (context, themeProvider, _) {
            return Text(AppStrings.get(themeProvider.language, 'user_settings'), style: const TextStyle(fontWeight: FontWeight.bold));
          }
        ),
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return ListView(
            padding: const EdgeInsets.all(20.0),
            children: [
              SwitchListTile(
                title: Text(AppStrings.get(themeProvider.language, 'dark_mode')),
                value: themeProvider.isDark,
                onChanged: (val) => themeProvider.toggleTheme(),
                secondary: Icon(themeProvider.isDark ? Icons.dark_mode : Icons.light_mode),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.text_fields),
                title: Text(AppStrings.get(themeProvider.language, 'font_size')),
                trailing: DropdownButton<AppFontSize>(
                  value: themeProvider.fontSize,
                  underline: const SizedBox(),
                  onChanged: (AppFontSize? newSize) {
                    if (newSize != null) themeProvider.setFontSize(newSize);
                  },
                  items: [
                    DropdownMenuItem(value: AppFontSize.small, child: Text(AppStrings.get(themeProvider.language, 'small_font'))),
                    DropdownMenuItem(value: AppFontSize.medium, child: Text(AppStrings.get(themeProvider.language, 'medium_font'))),
                    DropdownMenuItem(value: AppFontSize.extraLarge, child: Text(AppStrings.get(themeProvider.language, 'large_font'))),
                  ],
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(AppStrings.get(themeProvider.language, 'language')),
                trailing: DropdownButton<AppLanguage>(
                  value: themeProvider.language,
                  underline: const SizedBox(),
                  onChanged: (AppLanguage? newLang) {
                    if (newLang != null) themeProvider.setLanguage(newLang);
                  },
                  items: const [
                    DropdownMenuItem(value: AppLanguage.english, child: Text('English')),
                    DropdownMenuItem(value: AppLanguage.tamil, child: Text('தமிழ்')),
                    DropdownMenuItem(value: AppLanguage.hindi, child: Text('हिंदी')),
                  ],
                ),
              ),
            ],
          );
        }
      ),
    );
  }
}
