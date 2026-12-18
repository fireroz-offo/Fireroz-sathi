# Phase 1 architecture

The Flutter frontend is in `frontend/`, with a real Android Gradle host project and Kotlin `MainActivity`. Its six-screen onboarding runs locally; SharedPreferences persists `language`, `privacy_accepted_version`, `age_confirmed`, and `onboarding_complete`. Privacy acceptance is versioned (`1.0`). The app restores completion only when age confirmation, current privacy acceptance, and onboarding completion all exist. The age confirmation action is disabled until the explicit 18+ checkbox is checked.

The Node.js backend (`backend/`) is an independent health/config API foundation. The React/Vite admin panel (`admin-panel/`) is independent and intentionally not connected to operational or personal data. Phase 1 does not transmit wellness data or implement Phase 2 features. The supplied `demo/index.html` is only a visual reference; the app UI is implemented in Flutter source.
