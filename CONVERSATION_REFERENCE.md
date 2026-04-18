# Money Tracker: Project Reference & Conversation Summary

This document serves as a comprehensive record of the project development, technical architecture, and configuration decisions made during the localization and build optimization session.

## 1. Project Overview
**App Name:** Money Tracker (Daily Expenser)
**Objective:** A high-performance personal finance dashboard with native support for English, Tamil, and Hindi. Reimagined with a Samsung S25-inspired aesthetic and optimized for deployment on older Android devices (Min SDK 16).

---

## 2. Conversation Timeline & Accomplishments

### Phase 1: Dashboard Refinement & Grid Alignment
- **Feature:** Implemented a Budget Forecast section with dynamic cards.
- **Fix:** Resolved the "center-alignment" issue in the wrap layout by enforcing `double.infinity` width constraints, ensuring cards align to the left.
- **UI Logic:** Swapped hardcoded strings for dynamic `AppStrings` lookups across the Dashboard grid and list views.

### Phase 2: User Settings Consolidation
- **Architecture:** Migrated individual settings controls (Theme, Font, Language) from the `AppBar` into a dedicated **Settings Screen**.
- **UX:** Added a profile icon to the `BottomNavigationBar` to navigate to the new Settings UI.
- **Implementation:** Leveraged `Provider` for reactive state updates to Theme, Font Size, and Language across the entire app.

### Phase 3: Multi-Language Localization
- **Dictionaries:** Expanded `AppStrings` to include Hindi support alongside English and Tamil.
- **Dynamic Routing:** Integrated `AppStrings.get(...)` into Transaction Cards, Popups, and the Add Transaction screen.
- **Contextual Actions:** Localized standard interactive commands like "Edit", "Delete", and "Save".

### Phase 4: Build Environment & APK Generation
- **Branding:** Integrated `flutter_launcher_icons` to replace the default Flutter icon with the native `assets/app_logo.png`.
- **SDK Setup:** Automatically downloaded and configured the **Android SDK (API 33-36)** and accepted all licenses in the cloud environment.
- **Low-End Support:** Explicitly set `minSdkVersion` to **16** in `build.gradle.kts` to support older Android devices.
- **Final Result:** Successfully generated `app-release.apk` (50MB).

---

## 3. Technical Reference

### Localization Dictionary (Extract)
```dart
static const Map<String, Map<AppLanguage, String>> _localizedValues = {
  'daily_expenser': {
    AppLanguage.english: 'Money Tracker',
    AppLanguage.tamil: 'தினசரி செலவழிக்கப்பவர்',
    AppLanguage.hindi: 'दैनिक व्ययकर्ता',
  },
  'user_settings': {
    AppLanguage.english: 'User Settings',
    AppLanguage.tamil: 'பயனர் அமைப்புகள்',
    AppLanguage.hindi: 'उपयोगकर्ता सेटिंग्स',
  },
  // Full dictionary available in lib/utils/app_strings.dart
};
```

### Building the Project
If you need to regenerate the APK on a new machine, follow these steps:

1. **Install Dependencies:**
   ```bash
   flutter pub get
   ```
2. **Generate Icons:**
   ```bash
   dart run flutter_launcher_icons
   ```
3. **Build APK:**
   ```bash
   flutter build apk --release
   ```

---

## 4. Key Project Files
- **[app_strings.dart](file:///home/adminp3s/IdeaProjects/mobile_project/daily_expenser/lib/utils/app_strings.dart)**: Central source of truth for all translations.
- **[dashboard_screen.dart](file:///home/adminp3s/IdeaProjects/mobile_project/daily_expenser/lib/screens/dashboard_screen.dart)**: Core UI layout and navigation logic.
- **[settings_screen.dart](file:///home/adminp3s/IdeaProjects/mobile_project/daily_expenser/lib/screens/settings_screen.dart)**: Centralized user preferences menu.
- **[theme_provider.dart](file:///home/adminp3s/IdeaProjects/mobile_project/daily_expenser/lib/providers/theme_provider.dart)**: Global state management for look and feel.

---

## 5. Future Maintenance
1. **Persistent Settings:** Currently, theme/language choices reset on app restart. Implement `shared_preferences` in `ThemeProvider` to persist user choices.
2. **Category Management:** New categories added by the user should be mapped to the `AppStrings` logic or stored with their own translation key in the local DB.
3. **SDK Updates:** If the app fails to install on futuristic devices (API 35+), ensure the `compileSdk` and `targetSdk` in `build.gradle.kts` are bumped accordingly.
