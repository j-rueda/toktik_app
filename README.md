# TokTik App

A small Flutter demo app that mimics core ideas from short-video apps like TikTok. The project is a learning / demo app
that plays local video assets in a vertical feed, demonstrates simple state management with `provider`, and shows basic
UI animations and localization helpers.

---

## What this project does

- Plays video files bundled in the app (`assets/videos/`).
- Presents a vertical, swipeable/video-feed experience (single-video full-screen pages).
- Autoplays videos when visible and pauses when they go off-screen.
- Uses `provider` for lightweight state management (for example: like/bookmark state, current index).
- Demonstrates simple UI animations using `animate_do` and localized formatting using `intl`.

This is a demo/learning project — it is not a production-ready TikTok clone.

---

## Key components and packages

The project's `pubspec.yaml` (SDK: ^3.9.2) lists the following main dependencies:

- flutter (SDK)
- provider: state management (watching and notifying UI of changes)
- video_player: playing video assets and controlling playback
- animate_do: simple entrance and other UI animations
- intl: date/number formatting and localization helpers
- cupertino_icons: iOS-style icons

Assets:

- `assets/videos/` — contains example `.mp4` files (these are included in the app bundle through the `flutter.assets`
  section in `pubspec.yaml`).

Platforms present in the repository:

- Android, iOS, Web, Windows, macOS, Linux (project contains platform folders; the app should run on supported platforms
  with Flutter).

---

## Project structure (high level)

- `lib/`
    - `main.dart` — app entrypoint
    - `presentation/` — UI code (screens, widgets, providers)
    - `domain/` — entities and business models
    - `infrastructure/` — data models, repositories
    - `shared/` — shared data and helpers
    - `config/helpers/` and `config/theme/` — app helpers and theming

- `assets/videos/` — sample videos included with the project
- `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` — platform-specific projects

This layout is intended to separate UI, domain, and data layers for clarity and easier testing.

---

## Getting started (quick)

Prerequisites:

- Flutter SDK (matching or newer than the constraint in `pubspec.yaml`, e.g. Flutter 3.9.x+ recommended).
- A connected device or an emulator/simulator, or web support (Chrome) or desktop tooling installed.

Clone and run:

```bash
cd D:\danie\Documents\Flutter\toktik_app
flutter pub get
```

Run on the default device:

```bash
flutter run
```
---

## How to add or change videos

1. Put your `.mp4` files into `assets/videos/`.
2. Make sure `pubspec.yaml` has the assets path (this project already includes `assets/videos/`).
3. Use the existing video playback widgets (located under `lib/presentation/widgets` or similar) or add a new screen
   that uses `video_player` to load the asset by path:

- Example asset path: `assets/videos/1.mp4`

No special permissions are needed for playing packaged asset videos. For playing remote/video streams, ensure the
platform allows network access and add any necessary permissions (e.g., Android INTERNET permission for network
streaming).

---

## Developer notes

- State management: the project uses `provider` — look in `lib/presentation/providers/` to find provider implementations
  and how widget trees are wired.
- Video behavior: `video_player` controllers are typically created in the widget's `initState` and disposed in
  `dispose`.
- Animations: `animate_do` provides easy-to-use animated widgets (fadeIn, slideInUp, bounce, etc.).
- Localization & formatting: `intl` is available for formatting dates/numbers. If you plan to add multiple locales, add
  generated localization files or use `intl_translation`/Flutter's localization tooling.

---

## Main components and widgets

This focused list shows the principal runtime widgets and components used by the demo, and the files where they are
implemented (only the main ones are listed):

- Video playback
    - `VideoPlayer` & `VideoPlayerController` — implemented in `lib/presentation/widgets/video/fullscreen_player.dart`.
    - Supporting widgets in that file: `AspectRatio` (to keep video ratio), `CircularProgressIndicator` (shown while
      initializing/buffering), `GestureDetector` (tap to play/pause), `Stack`/`Positioned` (overlay UI).

- Vertical feed navigation
    - `PageView.builder` (vertical feed) — implemented in `lib/presentation/widgets/shared/video_scrollable_view.dart`.
      This provides full-screen swiping between videos and overlays per page.

- Action buttons and overlay controls
    - Buttons and action UI — implemented in `lib/presentation/widgets/shared/video_buttons.dart`.
    - Uses `IconButton` and a small `_CustomIconButton` helper; also imports `animate_do` for animated entry effects.

- State management
    - `ChangeNotifier` (provider) — main provider class in `lib/presentation/providers/discover_provider.dart` and wired
      into the app in `lib/main.dart` via `ChangeNotifierProvider`.
    - Provider usage: `context.watch`, `context.read`, and `Consumer` in the widget tree.

- Main screen / loading
    - `Scaffold` and loading indicators: `lib/presentation/screens/discover/discover_screen.dart` uses `Scaffold` and
      shows `CircularProgressIndicator` while content is loading.

- Common layout widgets used across the demo
    - `Stack`, `Positioned`, `Column`, `Row`, `Text`, `IconButton`, `SafeArea`/`Scaffold`, `AspectRatio`,
      `CircularProgressIndicator`.

