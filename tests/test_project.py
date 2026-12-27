from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]


class ProjectStructureTests(unittest.TestCase):
    def test_main_scene_exists(self):
        project = (ROOT / "project.godot").read_text(encoding="utf-8")
        self.assertIn('run/main_scene="res://scenes/startup.tscn"', project)
        self.assertTrue((ROOT / "scenes/startup.tscn").is_file())

    def test_scene_resources_exist(self):
        project_files = [
            ROOT / "project.godot",
            *ROOT.glob("scenes/*.tscn"),
            *ROOT.glob("scripts/*.gd"),
        ]
        for project_file in project_files:
            text = project_file.read_text(encoding="utf-8")
            for resource_path in re.findall(r'"res://([^"]+)"', text):
                self.assertTrue(
                    (ROOT / resource_path).is_file(),
                    f"{project_file.relative_to(ROOT)}: missing {resource_path}",
                )

    def test_android_workflow_and_manifest_exist(self):
        self.assertTrue((ROOT / ".github/workflows/android-build.yml").is_file())
        self.assertTrue((ROOT / "ASSET_MANIFEST.md").is_file())

    def test_bundled_offline_audio_exists(self):
        names = (
            "ui_click.wav",
            "ui_confirm.wav",
            "ui_back.wav",
            "city_ambience.wav",
            "footstep.wav",
            "vehicle_engine.wav",
            "rain_loop.wav",
            "cinematic_intro.wav",
        )
        for name in names:
            self.assertTrue((ROOT / "assets/audio" / name).is_file(), f"missing bundled audio: {name}")
        self.assertTrue((ROOT / "assets/audio/ui/click1.wav").is_file())
        self.assertTrue((ROOT / "assets/audio/ui/LICENSE.txt").is_file())

    def test_android_astc_texture_import_is_enabled(self):
        project = (ROOT / "project.godot").read_text(encoding="utf-8")
        self.assertIn("textures/vram_compression/import_etc2_astc=true", project)

    def test_expected_project_directories_exist(self):
        for directory in (
            ".github",
            "scenes",
            "scripts",
            "assets",
            "models",
            "textures",
            "audio",
            "animations",
            "fonts",
            "materials",
            "ui",
            "world",
            "systems",
            "tests",
        ):
            self.assertTrue((ROOT / directory).is_dir(), f"missing directory: {directory}")


if __name__ == "__main__":
    unittest.main()
