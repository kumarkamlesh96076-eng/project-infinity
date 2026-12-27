# Development Log

## Initial prototype

- Established a Godot 4.3, GDScript, Android/mobile-compatible GL Compatibility project.
- Added a skip-enabled studio/game intro, mobile-friendly main menu and informational secondary menu items.
- Added an original procedural city block, park trees, road markings, streetlights, dynamic sun angle, player movement/jump and an arcade starter vehicle.
- Added mobile joystick/action controls and local persistence for intro preference and basic progress.
- Added a GitHub Actions workflow that imports, headlessly opens, exports and checks an Android debug APK.
- Downloaded Kenney's CC0 UI SFX set from GitHub, retained its license, and wired `click1.wav` to the intro and menu buttons. Other asset hosts could not be downloaded in this session.

## Release gate

Local Android APK `build/PROJECT_INFINITY_VIKALPA_STUDIO.apk` now builds with Godot 4.3, passes `apksigner verify`, and has been checked with Android `aapt`. The GitHub Actions run must still pass to publish its artifact.

## Latest build diagnostics

- Repository created and pushed to `https://github.com/kumarkamlesh96076-eng/project-infinity`.
- Android export's missing ETC2/ASTC texture import setting was identified and enabled; the same condition caused the earlier generic export configuration failures.
- Local Godot 4.3 export now produces a 48 MB, debug-signed APK. APK signature verification and package metadata checks pass.
- GitHub Actions run `52128213176` succeeded using Godot 4.3 / Android API 34. Its APK passed signature/package verification and was uploaded as the `PROJECT-INFINITY-Android-APK` artifact.
- The verified artifact was published as the `v0.1.0` GitHub release asset. SHA-256: `2d1adc5f9bdfe67fede579dc1e9ea430e78ee8ce57deef378a3dbd780b825422`.
- The public Google Drive project archive could not be downloaded because `drive.google.com` DNS resolution failed in the session.
