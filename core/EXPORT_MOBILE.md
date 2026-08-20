# Mobile export

Android and iOS both export straight from Godot's built-in exporter
(`export_presets.cfg` presets 3/4) — there is no hand-maintained native
Android/iOS app project wrapping the Godot core in this template.

That's a deliberate divergence from Project-Mobile-Fortress, which wraps its
Godot core in native `android/` (Gradle) and `ios/` (Xcode) shell apps so it
can embed platform-native UI/store/ad SDKs around the Godot view. This
template ships without that shell because most new cross-platform Godot
projects don't need it on day one — it's a real amount of ongoing
maintenance (two more build systems, native-language glue code) that only
pays for itself once you actually need platform-native chrome around the
Godot view. If your game does need it, PMF's `android/` and `ios/` top-level
directories are the reference implementation to copy from.

## Android

```bash
just build::export-android   # writes exports/android/game_template.apk
```

Requires the Android SDK/NDK and Godot's Android export templates
installed (Editor > Manage Export Templates), plus a debug or release
keystore configured in the editor's Android export settings.

## iOS

```bash
just build::export-ios       # writes exports/ios/game_template.ipa
```

Requires a macOS host with Xcode installed — this recipe fails on Linux
(same constraint as the devcontainer, see `.devcontainer/README.md` if
present, or `README.md`'s "Export targets" section).
