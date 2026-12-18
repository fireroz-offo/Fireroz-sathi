# Fireroz Saathi — Phase 1 audit-fix report

**Scope:** Phase 1 only. No Phase 2 work has been started. The six Flutter onboarding screens remain: splash, welcome, language selection, privacy notice, adult confirmation, and completion. Fireroz Saathi branding and the light green/white visual system are retained. `frontend/`, `backend/`, and `admin-panel/` remain separate.

## Implementation and files changed

- Flutter: `frontend/lib/main.dart`, `frontend/test/widget_test.dart`, `frontend/pubspec.yaml`, and `frontend/pubspec.lock`. The app has separate English, Hindi, and Hinglish visible copy, maps those saved choices to supported Flutter locale tags, and persists language, privacy-notice version and acceptance, 18+ confirmation, and onboarding completion. Completion restoration requires valid stored acceptance/confirmation/completion state; the adult gate cannot be skipped by advancing without confirmation. Nine widget tests cover the six screens, navigation, language switching and persistence, privacy-version acceptance, age gating, and completion restoration.
- Android: `frontend/android/settings.gradle`, `build.gradle`, `app/build.gradle`, `gradle.properties`, app manifest/resources, Kotlin `MainActivity`, standard Gradle wrapper scripts/JAR/properties, and Android README. Wrapper distribution is Gradle 8.10.2 with its distribution SHA-256 pinned. Android app NDK is pinned to 26.1.10909125, the version required by the resolved Android plugin. The x86_64 GitHub Actions release build succeeded.
- Backend: `backend/src/app.js`, `backend/src/config.js`, `backend/tests/config.test.js`, `backend/documentation/api.md`, `backend/README.md`, and `.env.example`. `/api/v1/config` exposes Basic/Pro monthly INR prices as configurable provisional values (defaults INR 199/399); no wellness-data upload was added.
- Admin panel: `admin-panel/package.json`, `package-lock.json`, `tests/setup.test.js`, and README. Vite is pinned at 6.4.6; audit was run without forced upgrades. The admin panel remains a setup/build foundation and is not represented as a functional dashboard.
- ZIP/CI/docs: `.github/workflows/build.yml`, `.github/workflows/unzip.yml`, `.github/scripts/safe_extract.py`, `.github/scripts/test_safe_extract.py`, root README, and Phase 1 documentation. CI uses Ubuntu 24.04 (x86_64), installs the pinned NDK, and treats formatting, analysis, tests, and APK-build failures as fatal. ZIP extraction validates root-level folders and retains path traversal and symlink rejection.

## Verification actually run

| Check | Result |
|---|---|
| `flutter pub get` | PASS |
| `dart format --output=none --set-exit-if-changed .` | PASS |
| `flutter analyze` | PASS — “No issues found!” |
| `flutter test` | PASS — 9 widget tests |
| Backend `npm test` | PASS — 2 tests |
| Admin `npm ci` | PASS |
| Admin `npm audit --audit-level=moderate` | PASS — 0 vulnerabilities |
| Admin `npm test` | PASS — 1 test |
| Admin `npm run build` | PASS — Vite 6.4.6 production build |
| Gradle wrapper version | PASS — wrapper downloaded and reported Gradle 8.10.2 |
| Local ARM64 `flutter build apk --release` attempt | FAILED locally: Flutter 3.24.5 lacks the Android AOT `gen_snapshot` binaries for `linux-arm64` and the font-subset utility; build stopped during Flutter asset/AOT compilation. The x86_64 CI result below is the successful release verification. |
| GitHub Actions: Phase 1 build and tests | PASS — [run 50349354406](https://github.com/fireroz-offo/Fireroz-sathi/actions/runs/50349354406), commit `ef06c71f961e827ac4c57667030af042c3b43df6`; all job steps succeeded. Flutter 3.24.5 on Ubuntu 24.04 x86_64; Flutter format/analyze/tests, backend/admin checks, release APK, ZIP packaging and extraction validation passed. |
| APK output path | PASS in CI — `frontend/build/app/outputs/flutter-apk/app-release.apk`; downloaded artifact size 43,343,566 bytes; APK Analyzer returned application ID `com.fireroz.saathi`, versionCode `1`, versionName `1.0.0`. [APK artifact](https://github.com/fireroz-offo/Fireroz-sathi/actions/runs/50349354406/artifacts/17250616645). |
| Safe extraction tests | PASS — 3 tests against the freshly generated ZIP: root-layout extraction, traversal rejection, and symlink rejection. |
| ZIP integrity and contents | PASS — `unzip -t` reported no errors; root contains `.github/`, `admin-panel/`, `backend/`, `docs/`, and `frontend/`; no local.properties, build output, dependency cache, or Python bytecode was included. |

The local ARM64 APK attempt failed because the local Flutter host cache lacks required Android artifacts; the x86_64 GitHub Actions build subsequently succeeded. The run uploaded the [Phase 1 ZIP artifact](https://github.com/fireroz-offo/Fireroz-sathi/actions/runs/50349354406/artifacts/17251250575). Both artifact links are associated with that completed workflow run.

## Release status and limitations

Phase 1 release verification is complete on GitHub Actions. The local ARM64 environment still cannot reproduce the APK build, but CI produced and uploaded a release APK. Subscription prices are sample defaults only and remain configurable/provisional. The admin panel is not a functional dashboard. Phase 2 has not begun and requires separate explicit instruction.
