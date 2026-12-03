#!/usr/bin/env python3
"""Check and package local Jieshuo projects; never execute project Lua or install to a phone."""
import argparse
from pathlib import Path
import shutil
import subprocess
import zipfile

EXT = {"plugin": ".ppk", "tool": ".xpk", "voice": ".vpk"}

def check(kind, project, checker=None):
    if project.is_symlink() or not project.is_dir() or not (project / "main.lua").is_file():
        raise ValueError("Project directory must have main.lua at the root; no symlinks")
    files = []
    for path in sorted(project.rglob("*")):
        if path.is_symlink():
            raise ValueError("Symbolic links are not supported: " + str(path))
        if any(p.startswith(".") or p == "__pycache__" for p in path.relative_to(project).parts):
            continue
        if path.is_file():
            files.append(path)
    main = project / "main.lua"
    if not main.stat().st_size:
        raise ValueError("main.lua is empty")
    main.read_text(encoding="utf-8")
    for wrong in ("main.js", "main.ts", "index.js", "index.ts", "package.json"):
        if (project / wrong).exists():
            raise ValueError("Unexpected non-Lua entry/runtime: " + wrong + "; verify project manually")
    print("Structure: OK; files:", len(files))
    if checker:
        # Explicitly chosen trusted local checker that accepts filenames and only parses.
        for file in files:
            if file.suffix == ".lua":
                subprocess.run([checker, str(file.resolve())], check=True, timeout=30)
        print("Lua syntax: checked by explicitly selected checker", checker, "(not Android execution)")
    else:
        compiler = next((shutil.which(n) for n in ("luac5.3", "luac", "luac5.4") if shutil.which(n)), None)
        if compiler:
            failed=[]
            for file in files:
                if file.suffix == ".lua":
                    result=subprocess.run([compiler, "-p", str(file.resolve())], timeout=30, capture_output=True,text=True)
                    if result.returncode: failed.append((file,result.stderr))
            if failed:
                for f,err in failed: print("Portable Lua check failed:",f,err)
                raise ValueError("Stock Lua rejected input. This is INCONCLUSIVE for Jieshuo extensions; use a trusted matching parser with --checker. Packaging stopped to avoid shipping an unchecked failure.")
            print("Lua syntax: portable parser passed", compiler, "(not proof of target runtime compatibility)")
        else:
            print("Lua syntax: NOT CHECKED (no parser available)")
    return files

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("action",choices=["check","pack"])
    p.add_argument("kind",choices=EXT)
    p.add_argument("project",type=Path)
    p.add_argument("output",type=Path,nargs="?")
    p.add_argument("--checker",help="Trusted local syntax-only executable accepting one Lua filename (optional; not included)")
    a=p.parse_args()
    files=check(a.kind,a.project,a.checker)
    if a.action=="pack":
        if a.output is None or a.output.suffix.lower()!=EXT[a.kind]: p.error("output must have extension "+EXT[a.kind])
        if a.output.resolve().is_relative_to(a.project.resolve()): p.error("output must be outside the project folder")
        with zipfile.ZipFile(a.output,"x",compression=zipfile.ZIP_DEFLATED) as z:
            for file in files: z.write(file,file.relative_to(a.project).as_posix())
        with zipfile.ZipFile(a.output) as z:
            assert "main.lua" in z.namelist() and z.testzip() is None
        print("Package:",a.output,"(not installed or phone-tested)")

if __name__=="__main__": main()
