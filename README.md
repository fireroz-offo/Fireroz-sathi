# Fireroz Saathi — Phase 1

Fireroz Saathi is the app's consistent product name and branding. Phase 1 contains a Flutter Android frontend, an independent Node backend foundation, and an independent React admin-panel foundation. It is limited to onboarding: splash, welcome, language selection, privacy notice, adult confirmation, and completion. Phase 2 has not been started.

## Project folders

- `frontend/`: Flutter application and Android Gradle/Kotlin project.
- `backend/`: independent Node.js API foundation and health/config tests.
- `admin-panel/`: independent React/Vite admin foundation with setup/build test.
- `docs/`: Phase 1 architecture, design system, and truthful test report.
- `demo/`: supplied HTML prototype, retained as a visual reference only; it is not evidence of Flutter implementation.

Flutter dependency resolution, formatting, analysis, all nine widget tests, backend tests (2), admin test (1), admin production build, and dependency audit (0 vulnerabilities) passed in GitHub Actions. The x86_64 CI release build produced an APK with application ID `com.fireroz.saathi`; see [`docs/phase-1-report.md`](docs/phase-1-report.md) for the run, artifact links, and size. The local ARM64 Flutter cache cannot build the APK because its host AOT/font-subset artifacts are missing. Phase 2 has not started.
