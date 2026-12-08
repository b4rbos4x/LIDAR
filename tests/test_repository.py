import unittest
import xml.etree.ElementTree as ET
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


class TestLIROSRepository(unittest.TestCase):

    def test_package_exists(self):
        self.assertTrue(
            (ROOT / "src/mogbe-main/package.xml").is_file()
        )

    def test_package_name(self):
        root = ET.parse(
            ROOT / "src/mogbe-main/package.xml"
        ).getroot()

        self.assertEqual(root.findtext("name"), "mogbe")

    def test_package_description(self):
        root = ET.parse(
            ROOT / "src/mogbe-main/package.xml"
        ).getroot()

        description = root.findtext("description") or ""

        self.assertTrue(description.strip())
        self.assertNotIn("TODO", description)

    def test_package_license(self):
        root = ET.parse(
            ROOT / "src/mogbe-main/package.xml"
        ).getroot()

        self.assertEqual(
            root.findtext("license"),
            "BSD-3-Clause"
        )

    def test_package_maintainer(self):
        root = ET.parse(
            ROOT / "src/mogbe-main/package.xml"
        ).getroot()

        maintainer = root.find("maintainer")

        self.assertIsNotNone(maintainer)
        self.assertTrue(maintainer.text.strip())
        self.assertNotEqual(
            maintainer.get("email"),
            "user@todo.todo"
        )

    def test_dependencies_lock(self):
        path = ROOT / "dependencies/repos.lock"

        self.assertTrue(path.is_file())

        content = path.read_text(encoding="utf-8")

        for dependency in [
            "serial",
            "diffdrive_arduino",
            "ldlidar_stl_ros2"
        ]:
            self.assertIn(dependency, content)

        revisions = re.findall(
            r"\b[0-9a-f]{40}\b",
            content
        )

        self.assertGreaterEqual(len(revisions), 3)

    def test_dockerfile_exists(self):
        self.assertTrue(
            (ROOT / "docker/Dockerfile").is_file()
        )

    def test_slam_configuration_exists(self):
        self.assertTrue(
            (
                ROOT /
                "config/mapper_params_online_async.yaml"
            ).is_file()
        )

    def test_original_license_preserved(self):
        self.assertTrue(
            (ROOT / "src/mogbe-main/LICENSE").is_file()
        )


if __name__ == "__main__":
    unittest.main()
