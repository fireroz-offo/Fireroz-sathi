# Fireroz Saathi — Phase 1

Fireroz Saathi is the app's consistent product name and branding. Phase 1 contains a Flutter Android frontend, an independent Node backend foundation, and an independent React admin-panel foundation. It is limited to onboarding: splash, welcome, language selection, privacy notice, adult confirmation, and completion. Phase 2 has not been started.

## Project folders

- `frontend/`: Flutter application and Android Gradle/Kotlin project.
- `backend/`: independent Node.js API foundation and health/config tests.
- `admin-panel/`: independent React/Vite admin foundation with setup/build test.
- `docs/`: Phase 1 architecture, design system, and truthful test report.
- `demo/`: supplied HTML prototype, retained as a visual reference only; it is not evidence of Flutter implementation.

Flutter dependency resolution, formatting, analysis, all nine widget tests, backend tests (2), admin test (1), admin production build, and dependency audit (0 vulnerabilities) passed in [final GitHub Actions run 50351570016](https://github.com/fireroz-offo/Fireroz-sathi/actions/runs/50351570016). Its x86_64 release build produced an APK with application ID `com.fireroz.saathi`. A follow-up run encountered Maven Central HTTP 429 responses; the Gradle mirror fix was verified in the final run. See [`docs/phase-1-report.md`](docs/phase-1-report.md) for artifact links and details. The local ARM64 Flutter cache still lacks Android AOT/font-subset artifacts. Phase 2 has not started.
