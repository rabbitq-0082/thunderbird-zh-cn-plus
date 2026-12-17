# SPDX-License-Identifier: MPL-2.0
"""Build the Thunderbird 162 Chinese language supplement with Python 3.9+."""

import hashlib
import json
import re
import stat
import tempfile
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "src"
OUTPUT = ROOT / "dist" / "Thunderbird-162-zhCN.xpi"
RESOURCE = re.compile(r"localization/zh-CN/(?:[A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+\.ftl")
# The original archive spans two DOS timestamp intervals. Keep the boundary
# tied to the filename so adding a new resource never shifts the other entries.
SECOND_INTERVAL = "localization/zh-CN/messenger/preferences/cookies.ftl"


def check_path(path):
    """Allow ordinary, visible files and directories only, including on Windows."""
    info = path.lstat()
    attrs = getattr(info, "st_file_attributes", 0)
    forbidden = stat.FILE_ATTRIBUTE_REPARSE_POINT | stat.FILE_ATTRIBUTE_HIDDEN
    if path.name.startswith(".") or attrs & forbidden or stat.S_ISLNK(info.st_mode):
        raise ValueError(f"Hidden file, link or junction rejected: {path}")
    if stat.S_ISREG(info.st_mode):
        if info.st_nlink != 1:
            raise ValueError(f"Hard link rejected: {path}")
        return "file"
    if stat.S_ISDIR(info.st_mode):
        return "directory"
    raise ValueError(f"Special file rejected: {path}")


def unique_object(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError(f"Duplicate manifest field: {key}")
        obj[key] = value
    return obj


def validate_manifest(text):
    """The release has only one locale, no executable code and no permissions."""
    doc = json.loads(text, object_pairs_hook=unique_object)
    if not isinstance(doc, dict):
        raise ValueError("Invalid manifest")
    fields = {"manifest_version", "langpack_id", "name", "description", "version",
              "browser_specific_settings", "languages"}
    if set(doc) != fields or doc["manifest_version"] != 2:
        raise ValueError("Unexpected manifest fields or format")
    if doc["langpack_id"] != "zh-CN-supplement":
        raise ValueError("Unexpected language pack ID")
    for field in ("name", "description", "version"):
        if not isinstance(doc[field], str) or not doc[field].strip():
            raise ValueError(f"Invalid manifest field: {field}")
    gecko = {
        "id": "zhcn-supplement-162@local.invalid",
        "strict_min_version": "162.0",
        "strict_max_version": "162.*",
    }
    if doc["browser_specific_settings"] != {"gecko": gecko}:
        raise ValueError("Unexpected add-on ID or version range")
    languages = doc["languages"]
    if not isinstance(languages, dict) or set(languages) != {"zh-CN"}:
        raise ValueError("Expected the zh-CN locale only")
    locale = languages["zh-CN"]
    if (not isinstance(locale, dict) or set(locale) != {"version", "chrome_resources"}
            or locale["chrome_resources"] != {} or not isinstance(locale["version"], str)):
        raise ValueError("Unexpected locale settings")


def collect(src):
    if check_path(src) != "directory":
        raise ValueError("Missing source directory")
    files = {}
    pending = [src]
    seen = set()
    while pending:
        for path in pending.pop().iterdir():
            kind = check_path(path)
            name = path.relative_to(src).as_posix()
            if name.casefold() in seen:
                raise ValueError(f"Case-insensitive filename collision: {name}")
            seen.add(name.casefold())
            if kind == "directory":
                pending.append(path)
                continue
            if name != "manifest.json" and not RESOURCE.fullmatch(name):
                raise ValueError(f"Unexpected file: {name}")
            data = path.read_bytes()
            text = data.decode("utf-8")
            if "\0" in text:
                raise ValueError(f"Binary content in {name}")
            if name == "manifest.json":
                validate_manifest(text)
            files[name] = data
    if "manifest.json" not in files or len(files) < 2:
        raise ValueError("Both the manifest and language resources are required")
    return files


def build():
    files = collect(SOURCE)
    OUTPUT.parent.mkdir(exist_ok=True)
    if check_path(OUTPUT.parent) != "directory":
        raise ValueError("Invalid output directory")
    if OUTPUT.exists() or OUTPUT.is_symlink():
        if check_path(OUTPUT) != "file":
            raise ValueError("Invalid output path")
    names = ["manifest.json", *sorted(set(files) - {"manifest.json"})]
    with tempfile.TemporaryDirectory(dir=OUTPUT.parent) as tmp:
        candidate = Path(tmp) / OUTPUT.name
        with zipfile.ZipFile(candidate, "x") as archive:
            for name in names:
                second = 2 if name != "manifest.json" and name >= SECOND_INTERVAL else 0
                entry = zipfile.ZipInfo(name, (2026, 12, 17, 10, 46, second))
                entry.create_system = 0
                entry.external_attr = 0o600 << 16
                archive.writestr(entry, files[name], compress_type=zipfile.ZIP_DEFLATED,
                                 compresslevel=6)
        with zipfile.ZipFile(candidate) as archive:
            if archive.namelist() != names or any(
                archive.read(name) != files[name] for name in names
            ):
                raise ValueError("Archive verification failed")
        candidate.replace(OUTPUT)
    print(f"{len(files) - 1} Fluent resources and manifest.json")
    print(f"{hashlib.sha256(OUTPUT.read_bytes()).hexdigest()}  {OUTPUT.name}")


if __name__ == "__main__":
    build()
