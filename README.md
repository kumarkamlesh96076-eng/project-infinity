# PROJECT INFINITY

**ONE WORLD. INFINITE EXPERIENCES. NO SEPARATE GAMES.**  
**MADE BY VIKALPA STUDIO**

PROJECT INFINITY is an offline-first Godot 4 mobile prototype. The current playable slice contains a procedurally assembled small city, third-person on-foot movement, a simple drivable starter car, a day-light cycle, touch controls, and local settings/progress persistence.

This is a foundation build, not the complete AAA-scale feature list. It targets Godot 4.3 stable and Android's GL Compatibility renderer. The Kenney UI pack's CC0 click WAV is wired to intro/menu buttons. There are no implemented missions, NPC AI, weather simulation, ride attractions, music score, swimming, or additional playable activities yet. The menu's Garage, Profile and Settings entries are labeled honestly; they do not claim systems that are not present.

## Build an Android APK from GitHub on a phone

1. Create a private GitHub repository named `project-infinity` and upload the files in this project, preserving folders. GitHub's mobile website can upload files from the phone's file picker; for a folder tree, upload a ZIP's extracted contents or use GitHub's web editor to add files.
2. Push to the `main` branch. The workflow at `.github/workflows/android-build.yml` runs on each push.
3. In the repository, open **Actions → Android APK → latest run**. Wait for the job to finish successfully, open **Artifacts**, and download `PROJECT-INFINITY-Android-APK`. It contains `PROJECT_INFINITY_VIKALPA_STUDIO.apk`.
4. On Android, open the APK from Downloads and allow installation from that source if Android asks. The APK is debug-signed for local testing; it is not a Play Store release.

To run a build manually, open **Actions → Android APK → Run workflow**.

## Controls

- **Desktop:** WASD or arrow keys to move; Space to jump; E to enter/exit the nearby car.
- **Touchscreen:** left virtual joystick to move/steer; JUMP and INTERACT buttons on the right.
- While driving, forward/back on the joystick controls throttle and left/right steers. INTERACT exits the car.

The camera is third-person. Save data is stored locally in Godot's `user://` directory. The intro is shown once and that preference is saved.

## Development and checks

The Android Actions workflow installs Godot 4.3 stable, Java 17 and Android API 34/build tools; it imports assets, runs Python and Godot validation, exports a signed APK, verifies its APK signature and package metadata, then uploads it.

For a local check with Python: `python3 -m unittest discover -s tests -v`. To run the game, open this folder in Godot 4.4.1 and press Play.

## Assets and licensing

All current world geometry is procedural and authored in GDScript. No downloaded third-party models, textures, fonts, or sound files are required. See [ASSET_MANIFEST.md](ASSET_MANIFEST.md) and [ASSET_CHECKLIST.md](ASSET_CHECKLIST.md) for candidate optional assets and their verification status.

## Current completion report

| Feature | State |
| --- | --- |
| Startup/logo sequence and skip preference | Implemented (visual; no original audio track yet) |
| Menu navigation | Implemented; settings/garage/profile are informational placeholders |
| Procedural city slice and ambient light cycle | Implemented |
| Third-person movement and jump | Implemented |
| Starter car entry, exit and arcade steering | Implemented |
| On-screen joystick and action buttons | Implemented |
| Local save for intro preference and basic progress | Implemented |
| Android APK | Locally built and verified as a signed APK; GitHub Actions artifact pending |
| Kenney UI audio | CC0 `click1.wav` downloaded and used for intro/menu button presses |
| NPCs, full open world, missions, activities, advanced vehicle physics, audio, weather | Not implemented |
