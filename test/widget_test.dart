import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fifth_claude/core/data_source/local_source/prefs_manager.dart';
import 'package:fifth_claude/main.dart';

void main() {
  testWidgets('Splash shows then opens onboarding for a new user',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await PreferencesManager().init();

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Trending News'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });
}
