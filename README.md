<p align="center">
  <img src="assets/icon/backat_logo.png" width="96" alt="BackAt. logo" />
</p>

<h1 align="center">BackAt.</h1>

**BackAt.** is an open-source, local-only cross-platform app (Android, macOS, Windows) that reminds you the exact minute an AI service's usage limit replenishes—so you can copy your queued prompt and get straight back to work.

> **Privacy Promise**: BackAt. stores everything locally in SQLite (Drift). It has **no backend, no accounts, no analytics, and zero network calls** (except opening a service URL in your browser when you tap *Open service*). **Your queued prompts never leave your device.**

---

## Screenshots

<p align="center">
  <img src="docs/screenshots/home-services.jpg" width="210" alt="BackAt. Home screen with tracked AI services" />
  <img src="docs/screenshots/service-detail.jpg" width="210" alt="BackAt. Service details, prompt queue, and window timetable" />
  <img src="docs/screenshots/add-service.jpg" width="210" alt="BackAt. Preset library with AI brand icons" />
  <img src="docs/screenshots/home-empty.jpg" width="210" alt="BackAt. Empty state" />
</p>

## Download

Grab the latest prebuilt installers directly from [GitHub Releases](https://github.com/iamsaahilkapoor/BackAt/releases/latest):
- **Android**: `BackAt-android.apk` (and `BackAt-android.aab`)
- **macOS**: `BackAt-macos.dmg`
- **Windows**: `BackAt-windows-x64.zip`

---

## Features

- **Preset Library & Custom Services**: Starter presets in `assets/presets.json` for Claude, ChatGPT, Gemini, Cursor, Lovable, Bolt, Antigravity, Perplexity, Grok, and GitHub Copilot—plus fully custom services and multiple accounts per service (e.g., *Claude Pro · Personal*, *Claude Pro · Work*).
- **Accurate Window Prediction + Manual Confirmation**: Supports `from_first_message`, `from_exhaustion`, `fixed_daily`, `weekly`, `monthly_credits`, and `custom` windows, and always lets you confirm or adjust the exact reset date & time shown by the AI service.
- **Local Prompt Queue**: Queue your next prompt for any service with live character count. Tapping **Copy Prompt** copies it to your clipboard and clears the queue (preserving a snapshot in local cooldown history).
- **Exact Notifications**:
  - **Android**: Uses `USE_EXACT_ALARM` / `SCHEDULE_EXACT_ALARM` + `RECEIVE_BOOT_COMPLETED` so alerts fire on the exact minute even after app closure or device reboot, with in-notification actions (*Copy prompt*, *Open service*, *Snooze 5 min*, *Dismiss*).
  - **macOS & Windows**: Scheduled local notifications + desktop system tray / menu bar countdown with *Copy next prompt* and *Minimize to tray on close*.
  - Optional **5-minute pre-notification** toggleable per service.
- **Rest-of-Day Window Timetable**: Computes remaining reset windows for the day in your local timezone (handling DST transitions accurately) when the service's rule supports it.
- **JSON Backup**: Export and import all services, cooldowns, and settings as a single JSON file.
- **Desktop Keyboard Shortcuts**: `Ctrl/Cmd + N` to add a service, `Ctrl/Cmd + K` to focus search.

---

## Build Instructions

### Prerequisites
- Flutter SDK (`3.50+` / Dart `3.14+`)
- **Windows**: Enable **Developer Mode** (`start ms-settings:developers`) for Flutter plugin symlinks, plus Visual Studio 2022 with C++ Desktop workload.
- **macOS**: Xcode + CocoaPods.
- **Android**: Android SDK (API 34+ recommended) + JDK 17.

### Setup & Code Generation
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### Run & Build
- **Analyze & Test**:
  ```bash
  flutter analyze
  flutter test
  ```
- **Android**:
  ```bash
  flutter run -d android
  flutter build apk --release
  flutter build appbundle --release
  ```
- **macOS**:
  ```bash
  flutter run -d macos
  flutter build macos --release
  ```
- **Windows**:
  ```bash
  flutter run -d windows
  flutter build windows --release
  ```

---

## Contributing a Preset

Presets live in [`assets/presets.json`](assets/presets.json). To add or update a service preset via PR:
1. Add an entry under `"presets"` with `id`, `serviceName`, `planName`, `windowType` (`from_first_message`, `from_exhaustion`, `fixed_daily`, `weekly`, `monthly_credits`, `custom`), `windowDurationMinutes`, `resetBehaviourNotes`, `serviceUrl`, `colorHex`, and `iconKey`.
2. If the vendor's exact reset rule varies or is unconfirmed, state that clearly in `resetBehaviourNotes` rather than guessing.
3. Run `flutter test` and submit your PR.

---

## Roadmap

- **v1.1 — Android Home-Screen Widget**: Native `AppWidgetProvider` via `home_widget` displaying the next resetting service countdown directly on the Android home screen.
- **v1.2 — Linux Packaging**: AppImage / Flatpak release artifacts in GitHub Actions.
- **v1.3 — Preset Auto-Suggestions**: Optional community preset diff checker (offline/manual import).

---

## License

MIT License — see [LICENSE](LICENSE).
