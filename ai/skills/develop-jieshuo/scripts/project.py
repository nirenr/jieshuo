#!/usr/bin/env python3
"""Local project check/pack helper. Never executes Lua or installs to a device."""
import argparse
from pathlib import Path
import shutil
import subprocess
import zipfile

EXT = {"plugin": ".ppk", "tool": ".xpk", "voice": ".vpk"}

def check(kind, project):
    if not project.is_dir() or not (project / "main.lua").is_file():
        raise ValueError("Project must be a directory with main.lua at its root")
    files = []
    for path in sorted(project.rglob("*")):
        if path.is_symlink():
            raise ValueError("Symbolic links are not supported: " + str(path))
        if any(p.startswith(".") for p in path.relative_to(project).parts):
            continue
        if path.is_file():
            files.append(path)
    if not (project / "main.lua").stat().st_size:
        raise ValueError("main.lua is empty")
    print("Structure: OK; files:", len(files))
    compiler = next((shutil.which(n) for n in ("luac5.3", "luac", "luac5.4") if shutil.which(n)), None)
    if compiler:
        for file in files:
            if file.suffix == ".lua":
                subprocess.run([compiler, "-p", str(file.resolve())], check=True)
        print("Lua syntax: checked by", compiler, "(not Android runtime)")
    else:
        print("Lua syntax: NOT CHECKED (luac unavailable)")
    return files

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("action", choices=["check", "pack"])
    p.add_argument("kind", choices=EXT)
    p.add_argument("project", type=Path)
    p.add_argument("output", type=Path, nargs="?")
    a = p.parse_args()
    files = check(a.kind, a.project)
    if a.action == "pack":
        if a.output is None or a.output.suffix.lower() != EXT[a.kind]:
            p.error("output must have extension " + EXT[a.kind])
        if a.output.resolve().is_relative_to(a.project.resolve()):
            p.error("output must be outside the project folder")
        with zipfile.ZipFile(a.output, "x", compression=zipfile.ZIP_DEFLATED) as z:
            for file in files:
                z.write(file, file.relative_to(a.project).as_posix())
        with zipfile.ZipFile(a.output) as z:
            assert "main.lua" in z.namelist() and z.testzip() is None
        print("Package:", a.output, "(not installed or phone-tested)")

if __name__ == "__main__":
    main()
