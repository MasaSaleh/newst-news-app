# Newst — News App (Flutter)

A news app built during the **Mastering Flutter from Zero to Hero** course (lectures 13+), based on the course Figma design and powered by [NewsAPI](https://newsapi.org).

## Features
- Splash → Onboarding (shown once) → Login / Register → Home
- Live news from NewsAPI: trending slider, categories, pagination (load more on scroll)
- News details, share, open full article in the browser
- Search with debounce
- Bookmarks saved offline with **Hive**, filtered by category
- Profile: photo (camera / gallery), personal info, Terms & Conditions, logout
- **Arabic / English** with full RTL support, and news **country** selection

## Tech
| | |
|---|---|
| State management | Provider (`ChangeNotifier` + `Consumer`) |
| Networking | Dio (singleton `DioHelper`) |
| Local storage | SharedPreferences (singleton `PreferencesManager`), Hive |
| Packages | smooth_page_indicator, timeago, url_launcher, share_plus, image_picker |

## Project structure
```
lib/
├── core/            # theme, localization, widgets, data sources (local + remote)
└── features/        # splash, onboarding, auth, home, news_details, search,
                     # bookmark, profile, main_layout
```

## Run it
1. Get a free API key from https://newsapi.org
2. Copy `lib/core/config/api_keys.example.dart` to `lib/core/config/api_keys.dart` and put your key in it
   (this file is in `.gitignore` so the key is never pushed).
3. `flutter pub get` then `flutter run` on an Android/iOS device.

> NewsAPI's free plan only works from mobile apps (not Flutter Web) and returns at most 100 results per query.
