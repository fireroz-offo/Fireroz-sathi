import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

const green = Color(0xFF16A34A),
    pale = Color(0xFFDCFCE7),
    bg = Color(0xFFF7FDF8),
    ink = Color(0xFF14231A),
    privacyVersion = '1.0';
void main() => runApp(const FirerozSaathiApp());

enum Screen { splash, welcome, language, privacy, age, complete }

const copy = <String, Map<String, String>>{
  'english': {
    'brand': 'FIREROZ SAATHI',
    'tagline': 'Your personal health & lifestyle companion',
    'welcome': 'Namaste, I’m Saathi.',
    'welcomeBody':
        'Small daily steps, without the confusion. Hair, skin, weight and sleep — together in one place.',
    'start': 'Get started',
    'languageTitle': 'Choose your language',
    'languageBody': 'You can change this later.',
    'hindi': 'Hindi',
    'english': 'English',
    'hinglish': 'Hinglish',
    'hindiDesc': 'हिन्दी में',
    'englishDesc': 'Use English throughout the app',
    'hinglishDesc': 'Hindi + English mix',
    'continue': 'Continue',
    'privacyTitle': 'Your data, your choice.',
    'privacyBody':
        'Your wellness information stays on this device by default. Optional services may process limited operational data when you choose to use them. We do not send wellness details to a server during Phase 1.',
    'privacyAccept': 'I understand',
    'privacyVersion': 'Privacy notice version 1.0',
    'ageTitle': 'Are you 18 or older?',
    'ageBody':
        'Fireroz Saathi is intended only for adults. Confirm that you are at least 18 to continue.',
    'ageCheck': 'I confirm that I am 18 years old or older',
    'ageBlocked': 'You must confirm you are 18+ to continue.',
    'confirm': 'Confirm and continue',
    'completeTitle': 'You’re all set!',
    'completeBody':
        'Your Phase 1 setup is complete. Your language and consent choices are saved on this device.',
    'login': 'Login',
    'loginInfo': 'Login will be available in a later phase.'
  },
  'hindi': {
    'brand': 'FIREROZ SAATHI',
    'tagline': 'आपका व्यक्तिगत स्वास्थ्य और जीवनशैली साथी',
    'welcome': 'नमस्ते, मैं हूँ साथी।',
    'welcomeBody':
        'बिना उलझन, हर दिन छोटे कदम। बाल, त्वचा, वज़न और नींद — सब एक जगह।',
    'start': 'शुरू करें',
    'languageTitle': 'अपनी भाषा चुनें',
    'languageBody': 'आप इसे बाद में बदल सकते हैं।',
    'hindi': 'हिन्दी',
    'english': 'अंग्रेज़ी',
    'hinglish': 'हिंग्लिश',
    'hindiDesc': 'पूरी ऐप हिन्दी में',
    'englishDesc': 'पूरी ऐप अंग्रेज़ी में',
    'hinglishDesc': 'हिन्दी + अंग्रेज़ी',
    'continue': 'आगे बढ़ें',
    'privacyTitle': 'आपका डेटा, आपकी पसंद।',
    'privacyBody':
        'आपकी स्वास्थ्य जानकारी डिफ़ॉल्ट रूप से इसी डिवाइस पर रहती है। आपकी पसंद से उपयोग की गई वैकल्पिक सेवाएँ सीमित संचालन संबंधी डेटा संसाधित कर सकती हैं। Phase 1 में स्वास्थ्य जानकारी सर्वर पर नहीं भेजी जाती।',
    'privacyAccept': 'मैं समझ गया/गई',
    'privacyVersion': 'गोपनीयता सूचना संस्करण 1.0',
    'ageTitle': 'क्या आपकी उम्र 18 वर्ष या अधिक है?',
    'ageBody':
        'Fireroz Saathi केवल वयस्कों के लिए है। आगे बढ़ने के लिए पुष्टि करें कि आपकी उम्र कम-से-कम 18 वर्ष है।',
    'ageCheck': 'मैं पुष्टि करता/करती हूँ कि मेरी उम्र 18 वर्ष या अधिक है',
    'ageBlocked': 'आगे बढ़ने के लिए 18+ होने की पुष्टि आवश्यक है।',
    'confirm': 'पुष्टि करें और आगे बढ़ें',
    'completeTitle': 'आप तैयार हैं!',
    'completeBody':
        'Phase 1 की शुरुआत पूरी हुई। आपकी भाषा और सहमति इस डिवाइस पर सुरक्षित हैं।',
    'login': 'लॉगिन',
    'loginInfo': 'लॉगिन अगले चरण में उपलब्ध होगा।'
  },
  'hinglish': {
    'brand': 'FIREROZ SAATHI',
    'tagline': 'Aapka personal health & lifestyle companion',
    'welcome': 'Namaste, main hoon Saathi.',
    'welcomeBody':
        'Roz ke chhote steps, bina confusion. Baal, skin, weight aur sleep — sab ek jagah.',
    'start': 'Shuru karein',
    'languageTitle': 'Apni language chunein',
    'languageBody': 'Baad mein ise change kar sakte hain.',
    'hindi': 'Hindi',
    'english': 'English',
    'hinglish': 'Hinglish',
    'hindiDesc': 'App poori Hindi mein',
    'englishDesc': 'App poori English mein',
    'hinglishDesc': 'Hindi + English mix',
    'continue': 'Aage badhein',
    'privacyTitle': 'Aapka data, aapki choice.',
    'privacyBody':
        'Aapki wellness information default mein isi device par rehti hai. Aapki choice se use ki gayi optional services limited operational data process kar sakti hain. Phase 1 mein wellness details server par nahi bheji jaati.',
    'privacyAccept': 'Samajh gaya/gayi',
    'privacyVersion': 'Privacy notice version 1.0',
    'ageTitle': 'Kya aap 18 ya usse zyada hain?',
    'ageBody':
        'Fireroz Saathi sirf adults ke liye hai. Aage badhne ke liye confirm karein ki aapki age kam-se-kam 18 hai.',
    'ageCheck':
        'Main confirm karta/karti hoon ki meri age 18 saal ya usse zyada hai',
    'ageBlocked': 'Aage badhne ke liye 18+ confirmation zaroori hai.',
    'confirm': 'Confirm karke aage badhein',
    'completeTitle': 'Aap ready hain!',
    'completeBody':
        'Phase 1 setup complete hai. Aapki language aur consent isi device par save hain.',
    'login': 'Login',
    'loginInfo': 'Login agle phase mein available hoga.'
  }
};
Locale localeFor(String code) => switch (code) {
      'hindi' => const Locale('hi'),
      'english' => const Locale('en'),
      'hinglish' =>
        const Locale.fromSubtags(languageCode: 'en', countryCode: 'IN'),
      _ => const Locale.fromSubtags(languageCode: 'en', countryCode: 'IN'),
    };

String t(BuildContext c, String key) {
  final locale = Localizations.localeOf(c);
  final code = locale.languageCode == 'hi'
      ? 'hindi'
      : locale.countryCode == 'IN'
          ? 'hinglish'
          : 'english';
  return copy[code]![key]!;
}

class FirerozSaathiApp extends StatefulWidget {
  const FirerozSaathiApp({super.key, this.preferences});
  final SharedPreferences? preferences;
  @override
  State<FirerozSaathiApp> createState() => _AppState();
}

class _AppState extends State<FirerozSaathiApp> {
  SharedPreferences? prefs;
  String lang = 'hinglish';
  Screen screen = Screen.splash;
  bool ready = false;
  @override
  void initState() {
    super.initState();
    _restore();
  }

  Future<void> _restore() async {
    prefs = widget.preferences ?? await SharedPreferences.getInstance();
    lang = prefs!.getString('language') ?? 'hinglish';
    final valid = prefs!.getBool('age_confirmed') == true &&
        prefs!.getString('privacy_accepted_version') == privacyVersion &&
        prefs!.getBool('onboarding_complete') == true;
    screen = valid ? Screen.complete : Screen.welcome;
    if (mounted) setState(() => ready = true);
  }

  void go(Screen s) {
    if (s == Screen.age &&
        prefs?.getString('privacy_accepted_version') != privacyVersion) return;
    if (s == Screen.complete && prefs?.getBool('age_confirmed') != true) return;
    setState(() => screen = s);
  }

  Future<void> setLang(String v) async {
    await prefs?.setString('language', v);
    if (mounted) setState(() => lang = v);
  }

  Future<void> accept() async {
    await prefs?.setString('privacy_accepted_version', privacyVersion);
    go(Screen.age);
  }

  Future<void> confirm() async {
    await prefs?.setBool('age_confirmed', true);
    await prefs?.setBool('onboarding_complete', true);
    go(Screen.complete);
  }

  @override
  Widget build(BuildContext c) => MaterialApp(
      title: 'Fireroz Saathi',
      debugShowCheckedModeBanner: false,
      locale: localeFor(lang),
      supportedLocales: const [
        Locale('hi'),
        Locale('en'),
        Locale.fromSubtags(languageCode: 'en', countryCode: 'IN')
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: bg,
          colorScheme: ColorScheme.fromSeed(seedColor: green)),
      home: !ready
          ? const SplashScreen()
          : switch (screen) {
              Screen.splash => const SplashScreen(),
              Screen.welcome =>
                WelcomeScreen(onStart: () => go(Screen.language)),
              Screen.language => LanguageScreen(
                  selected: lang,
                  onSelect: setLang,
                  onContinue: () => go(Screen.privacy)),
              Screen.privacy => PrivacyScreen(onAccept: accept),
              Screen.age => AgeScreen(onConfirm: confirm),
              Screen.complete => const CompletionScreen()
            });
}

Widget button(String text, VoidCallback? action) => SizedBox(
    width: double.infinity,
    child: FilledButton(
        onPressed: action,
        style: FilledButton.styleFrom(
            backgroundColor: green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 17),
            shape: const StadiumBorder()),
        child: Text(text,
            style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))));

class PhaseScaffold extends StatelessWidget {
  const PhaseScaffold(
      {super.key,
      required this.title,
      required this.body,
      required this.children});
  final String title, body;
  final List<Widget> children;
  @override
  Widget build(BuildContext c) => Scaffold(
      appBar: AppBar(
          backgroundColor: bg,
          title: Text(t(c, 'brand'),
              style: const TextStyle(
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w900,
                  fontSize: 14))),
      body: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 32),
              children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 34,
                    height: 1.08,
                    fontWeight: FontWeight.w900,
                    color: ink)),
            const SizedBox(height: 12),
            Text(body,
                style: const TextStyle(
                    color: Color(0xFF526257), fontSize: 16, height: 1.5)),
            const SizedBox(height: 26),
            ...children
          ])));
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
      backgroundColor: pale,
      body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('🔥', style: TextStyle(fontSize: 60)),
        const Text('Fireroz Saathi',
            style: TextStyle(
                fontSize: 32, fontWeight: FontWeight.w900, color: ink)),
        Text(t(c, 'tagline')),
        const SizedBox(height: 24),
        const CircularProgressIndicator(color: green)
      ])));
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onStart});
  final VoidCallback onStart;
  @override
  Widget build(BuildContext c) => PhaseScaffold(
          title: t(c, 'welcome'),
          body: t(c, 'welcomeBody'),
          children: [
            Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                    color: pale, borderRadius: BorderRadius.circular(24)),
                child: Column(children: [
                  const Icon(Icons.local_fire_department,
                      color: green, size: 54),
                  Text(t(c, 'tagline'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, color: ink))
                ])),
            const SizedBox(height: 20),
            button(t(c, 'start'), onStart),
            Center(
                child: TextButton(
                    onPressed: () => showDialog<void>(
                        context: c,
                        builder: (_) => AlertDialog(
                            title: Text(t(c, 'login')),
                            content: Text(t(c, 'loginInfo')))),
                    child: Text(t(c, 'login'))))
          ]);
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen(
      {super.key,
      required this.selected,
      required this.onSelect,
      required this.onContinue});
  final String selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;
  @override
  Widget build(BuildContext c) {
    const codes = ['hindi', 'english', 'hinglish'];
    return PhaseScaffold(
        title: t(c, 'languageTitle'),
        body: t(c, 'languageBody'),
        children: [
          ...codes.map((code) => Card(
              color: selected == code ? pale : Colors.white,
              child: RadioListTile<String>(
                  value: code,
                  groupValue: selected,
                  activeColor: green,
                  title: Text(t(c, code),
                      style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(t(c, '${code}Desc')),
                  onChanged: (v) {
                    if (v != null) onSelect(v);
                  }))),
          const SizedBox(height: 16),
          button(t(c, 'continue'), onContinue)
        ]);
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key, required this.onAccept});
  final VoidCallback onAccept;
  @override
  Widget build(BuildContext c) => PhaseScaffold(
          title: t(c, 'privacyTitle'),
          body: t(c, 'privacyBody'),
          children: [
            Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.verified_user_outlined,
                          color: green, size: 32),
                      const SizedBox(height: 12),
                      Text(t(c, 'privacyVersion')),
                      const SizedBox(height: 8),
                      Text(t(c, 'privacyBody'))
                    ])),
            const SizedBox(height: 18),
            button(t(c, 'privacyAccept'), onAccept)
          ]);
}

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key, required this.onConfirm});
  final VoidCallback onConfirm;
  @override
  State<AgeScreen> createState() => _AgeState();
}

class _AgeState extends State<AgeScreen> {
  bool checked = false;
  @override
  Widget build(BuildContext c) =>
      PhaseScaffold(title: t(c, 'ageTitle'), body: t(c, 'ageBody'), children: [
        Card(
            color: Colors.white,
            child: CheckboxListTile(
                value: checked,
                activeColor: green,
                onChanged: (v) => setState(() => checked = v ?? false),
                title: Text(t(c, 'ageCheck')))),
        if (!checked)
          Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(t(c, 'ageBlocked'),
                  style: const TextStyle(color: Color(0xFFB42318)))),
        button(t(c, 'confirm'), checked ? widget.onConfirm : null)
      ]);
}

class CompletionScreen extends StatelessWidget {
  const CompletionScreen({super.key});
  @override
  Widget build(BuildContext c) => PhaseScaffold(
          title: t(c, 'completeTitle'),
          body: t(c, 'completeBody'),
          children: [
            Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                    color: pale, borderRadius: BorderRadius.circular(24)),
                child: const Icon(Icons.check_circle, color: green, size: 64)),
            const SizedBox(height: 14),
            Text(t(c, 'privacyVersion'))
          ]);
}
