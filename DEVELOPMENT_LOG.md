# Development Log

## Initial prototype

- Established a Godot 4.4.1, GDScript, Android/mobile-compatible GL Compatibility project.
- Added a skip-enabled studio/game intro, mobile-friendly main menu and informational secondary menu items.
- Added an original procedural city block, park trees, road markings, streetlights, dynamic sun angle, player movement/jump and an arcade starter vehicle.
- Added mobile joystick/action controls and local persistence for intro preference and basic progress.
- Added a GitHub Actions workflow that imports, headlessly opens, exports and checks an Android debug APK.
- External asset research could not be completed because DNS resolution failed in the session. The manifest labels candidate pages unverified; no third-party asset is claimed to be present.

## Release gate

The first APK is not verified until a GitHub Actions run completes the Android export and the resulting artifact can be downloaded. No APK has been built in this environment.
