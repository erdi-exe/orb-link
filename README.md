# Color Link

An addictive Android puzzle game built with **Kotlin** and **Jetpack Compose**. Connect matching colored circles on an 8×8 grid, chain combos, and climb the exponential scoring system.

## Features

- **Core gameplay**: 8×8 grid, drag-to-connect matching colors, gravity, refill, shuffle when stuck
- **Exponential scoring**: `chainLength² × levelMultiplier × comboMultiplier`
- **Polished UI**: Dark gradient theme, floating score animations, particle bursts, haptic feedback
- **Game modes**: Classic endless play + Daily Challenge (seeded board)
- **Persistence**: High scores, settings, and achievements via DataStore
- **Architecture**: MVVM, Repository pattern, Compose state management
- **Play Store ready**: Release build config, ProGuard, adaptive icon, privacy-friendly (no network)

## Requirements

- Android Studio Ladybug (2024.2.1) or newer
- JDK 17
- Android SDK 35

## Build & Run

1. Open the project folder in Android Studio
2. Let Gradle sync complete
3. Run on an emulator or device (API 26+)

### Command line

```bash
# Windows
gradlew.bat assembleDebug

# macOS / Linux
./gradlew assembleDebug
```

Release APK:

```bash
gradlew.bat assembleRelease
```

## Project Structure

```
app/src/main/java/com/colorlink/game/
├── MainActivity.kt          # Entry point & navigation
├── model/                   # Data models & UI state
├── domain/                  # Game engine, grid logic, scoring
├── data/                    # Repository & DataStore preferences
├── viewmodel/               # GameViewModel, SettingsViewModel
├── ui/
│   ├── screens/             # Start, Game, Game Over, Settings, Achievements
│   ├── components/          # GameBoard, HUD, buttons
│   └── theme/               # Colors, typography, theme
└── util/                    # Sound & haptic managers
```

## Scoring Formula

```
points = chainLength² × levelMultiplier × comboMultiplier

levelMultiplier = 1 + (level - 1) × 0.45
comboMultiplier = 1 + (combo - 1) × 0.6
level = 1 + moves / 8
```

Example progression:
| Stage | Chain | Level | Combo | Points |
|-------|-------|-------|-------|--------|
| Early | 2     | 1     | 1     | 4      |
| Early | 3     | 2     | 2     | ~20    |
| Mid   | 5     | 5     | 3     | ~175   |
| Late  | 8     | 10    | 5     | ~1,280 |

## Future Integrations

The project includes commented placeholders for:
- **Google Play Games Services** (leaderboards, achievements sync)
- **AdMob** (banner/interstitial ads)

Uncomment dependencies in `app/build.gradle.kts` and manifest meta-data when ready.

## License

MIT — use freely for learning or publishing.
