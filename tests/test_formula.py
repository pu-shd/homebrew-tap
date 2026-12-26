"""Validate the formula and its public artifact without executing downloaded code."""

import hashlib
import io
import json
import re
import urllib.request
import zipfile
from pathlib import Path

FORMULA = Path("Formula/sjobs.rb").read_text()
RELEASE = "https://github.com/pu-shd/sjobs/releases/download"


def field(name: str) -> str:
    choices: list[str] = re.findall(rf'^  {name} "([^"]+)"', FORMULA, re.MULTILINE)
    assert len(choices) == 1
    return choices[0]


def test_versioned_release() -> None:
    """A floating URL could silently change under a pinned version."""
    version = field("version")
    assert re.fullmatch(r"\d+\.\d+\.\d+", version)
    assert field("url") == f"{RELEASE}/v{version}/sjobs.pyz"
    assert re.fullmatch(r"[a-f0-9]{64}", field("sha256"))


def test_manager_and_interpreter() -> None:
    """The archive must use the managed interpreter and delegate upgrades to brew."""
    assert 'depends_on "python@3.14"' in FORMULA
    assert 'python3.14" -I' in FORMULA
    assert '(libexec/"HOME_BREW").write full_name' in FORMULA
    assert "test do" in FORMULA
    assert all(line.rstrip() == line for line in FORMULA.splitlines())


def test_published_archive() -> None:
    """Check that the public download matches what Homebrew will install."""
    version = field("version")
    assert re.fullmatch(r"\d+\.\d+\.\d+", version)
    with urllib.request.urlopen(f"{RELEASE}/v{version}/sjobs.pyz", timeout=30) as res:
        assert res.geturl().startswith("https://")
        blob = res.read(8 * 1024 * 1024)
    assert hashlib.sha256(blob).hexdigest() == field("sha256")
    with zipfile.ZipFile(io.BytesIO(blob)) as archive:
        assert json.loads(archive.read("sjobs.json")) == {
            "version": version,
            "project": "pu-shd/sjobs",
        }
        assert "sjobs/SKILL.md" in archive.namelist()
