import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fireroz_saathi/main.dart';

Widget localizedHarness(Widget child) => MaterialApp(
      locale: const Locale.fromSubtags(languageCode: 'en', countryCode: 'IN'),
      supportedLocales: const [
        Locale('en'),
        Locale.fromSubtags(languageCode: 'en', countryCode: 'IN')
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: child,
    );

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> start(WidgetTester tester) async {
    await tester.pumpWidget(const FirerozSaathiApp());
    await tester.pumpAndSettle();
  }

  Future<void> reachLanguage(WidgetTester tester) async {
    await tester.tap(find.text('Shuru karein'));
    await tester.pumpAndSettle();
  }

  Future<void> reachPrivacy(WidgetTester tester) async {
    await reachLanguage(tester);
    await tester.tap(find.text('Aage badhein'));
    await tester.pumpAndSettle();
  }

  testWidgets('Splash screen shows Fireroz Saathi branding', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
    expect(find.text('Fireroz Saathi'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Welcome screen navigates to language selection', (tester) async {
    await start(tester);
    expect(find.text('Namaste, main hoon Saathi.'), findsOneWidget);
    await reachLanguage(tester);
    expect(find.text('Apni language chunein'), findsOneWidget);
  });

  testWidgets('Language selection changes visible text and persists',
      (tester) async {
    await start(tester);
    await reachLanguage(tester);
    await tester.tap(find.text('English').first);
    await tester.pumpAndSettle();
    expect(find.text('Choose your language'), findsOneWidget);
    expect(find.text('You can change this later.'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('language'), 'english');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Your data, your choice.'), findsOneWidget);
  });

  testWidgets(
      'Hindi, English, and Hinglish selection updates localized screen text',
      (tester) async {
    await start(tester);
    await reachLanguage(tester);
    final options = find.byWidgetPredicate(
        (widget) => widget is RadioListTile && widget.value is String);
    Future<void> select(String code) async {
      final tiles = tester.widgetList<RadioListTile>(options).toList();
      final index = tiles.indexWhere((tile) => tile.value == code);
      expect(index, isNot(-1));
      await tester.tap(options.at(index));
      await tester.pumpAndSettle();
    }

    await select('hindi');
    expect(find.text('अपनी भाषा चुनें'), findsOneWidget);
    await select('english');
    expect(find.text('Choose your language'), findsOneWidget);
    await select('hinglish');
    expect(find.text('Apni language chunein'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('language'), 'hinglish');
  });

  testWidgets('Privacy notice is persisted with its version before age screen',
      (tester) async {
    await start(tester);
    await reachPrivacy(tester);
    expect(find.text('Privacy notice version 1.0'), findsOneWidget);
    await tester.tap(find.text('Samajh gaya/gayi'));
    await tester.pumpAndSettle();
    expect(find.text('Kya aap 18 ya usse zyada hain?'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('privacy_accepted_version'), '1.0');
  });

  testWidgets(
      'Age confirmation cannot be bypassed; completion persists only after checking',
      (tester) async {
    await start(tester);
    await reachPrivacy(tester);
    await tester.tap(find.text('Samajh gaya/gayi'));
    await tester.pumpAndSettle();
    final confirmButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Confirm karke aage badhein'));
    expect(confirmButton.onPressed, isNull);
    var prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('age_confirmed'), isNull);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm karke aage badhein'));
    await tester.pumpAndSettle();
    expect(find.text('Aap ready hain!'), findsOneWidget);
    prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('age_confirmed'), isTrue);
    expect(prefs.getBool('onboarding_complete'), isTrue);
  });

  testWidgets('Age screen alone cannot navigate to completion', (tester) async {
    var confirmed = false;
    await tester.pumpWidget(
        localizedHarness(AgeScreen(onConfirm: () => confirmed = true)));
    await tester.tap(find.text('Confirm karke aage badhein'));
    await tester.pump();
    expect(confirmed, isFalse);
  });

  testWidgets(
      'Completed onboarding restores only with age and current privacy version',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'language': 'english',
      'age_confirmed': true,
      'onboarding_complete': true,
      'privacy_accepted_version': '1.0'
    });
    await tester.pumpWidget(const FirerozSaathiApp());
    await tester.pumpAndSettle();
    expect(find.text('You’re all set!'), findsOneWidget);
    SharedPreferences.setMockInitialValues({
      'age_confirmed': true,
      'onboarding_complete': true,
      'privacy_accepted_version': 'old'
    });
    await tester.pumpWidget(
        const FirerozSaathiApp(key: ValueKey('invalid-consent-state')));
    await tester.pumpAndSettle();
    expect(find.text('Namaste, main hoon Saathi.'), findsOneWidget);
  });

  testWidgets('Privacy notice screen and completion screen render separately',
      (tester) async {
    await tester.pumpWidget(localizedHarness(PrivacyScreen(onAccept: () {})));
    expect(find.text('Aapka data, aapki choice.'), findsOneWidget);
    await tester.pumpWidget(localizedHarness(const CompletionScreen()));
    expect(find.text('Aap ready hain!'), findsOneWidget);
  });
}
