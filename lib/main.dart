import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'core/data_source/local_source/prefs_manager.dart';
import 'core/localization/app_strings.dart';
import 'core/localization/locale_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/time_formatter.dart';
import 'features/bookmark/controller/bookmark_controller.dart';
import 'features/bookmark/data/bookmark_local_source.dart';
import 'features/home/controller/home_controller.dart';
import 'features/splash/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesManager().init();

  await Hive.initFlutter();
  await Hive.openBox(BookmarkLocalSource.boxName);

  TimeFormatter.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LocaleController()),
        ChangeNotifierProvider(create: (context) => HomeController()),
        ChangeNotifierProvider(create: (context) => BookmarkController()),
      ],
      child: Consumer<LocaleController>(
        builder: (context, localeController, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Newst',
            theme: AppTheme.lightTheme,

            locale: localeController.locale,
            supportedLocales: AppStrings.supportedLocales,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
