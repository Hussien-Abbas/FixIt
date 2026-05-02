# FixIt — Onboarding Flow

AI-powered home repair guide mobile app. This project contains the full onboarding flow (7 screens) ending with a paywall, built with Flutter.

## Requirements

- Flutter SDK 3.x or later
- Dart SDK 3.x
- Android Studio / Xcode (for device/simulator)
- Internet connection (for Google Fonts)

## Setup & Run

```bash
# 1. Clone or unzip the project
cd fixit_onboarding

# 2. Install dependencies
flutter pub get

# 3. Run on connected device or simulator
flutter run

# 4. Build release APK (Android)
flutter build apk --release

# 5. Build iOS (macOS only)
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                         # Entry point & theme
├── screens/
│   ├── onboarding_flow.dart          # PageView controller + progress bar
│   ├── splash_screen.dart            # Screen 1 — Logo + animated scan card
│   ├── problem_screen.dart           # Screen 2 — Pain points
│   ├── solution_screen.dart          # Screen 3 — FixIt intro (dark)
│   ├── feature_camera_screen.dart    # Screen 4 — AI photo diagnosis
│   ├── feature_guide_screen.dart     # Screen 5 — Step-by-step guides
│   ├── feature_history_screen.dart   # Screen 6 — Repair history
│   └── paywall_screen.dart           # Screen 7 — Pricing & subscription
└── widgets/
    ├── app_theme.dart                 # Colors & text styles
    └── shared_widgets.dart            # Reusable buttons & chips
```

## Screens Overview

| # | Screen | Description |
|---|--------|-------------|
| 1 | Splash | Logo + animated scan illustration + Get Started CTA |
| 2 | Problem | Pain points — expensive plumbers, confusing searches |
| 3 | Solution | Dark screen — "Point your camera. We do the rest." |
| 4 | Feature: Camera | AI photo diagnosis demo with animated scanner |
| 5 | Feature: Guide | Step-by-step repair walkthrough example |
| 6 | Feature: History | Repair log + savings tracker |
| 7 | Paywall | 3 pricing tiers: Monthly $1.99 / Annual $14.99 / Lifetime $19.99 |

## Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `google_fonts` | ^6.1.0 | Fraunces (display) + DM Sans (body) |
| `smooth_page_indicator` | ^1.1.0 | Animated page dots |
| `flutter_animate` | ^4.3.0 | Entrance animations & micro-interactions |
